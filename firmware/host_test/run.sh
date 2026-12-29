#!/usr/bin/env bash
# Builds the real firmware for the PC and runs it against a simulated oven and
# Shelly, once per supported board (NM-CYD-C5, CrowPanel 2.8, Freenove 3.5"), checks that the bench sketch uses the
# same pins and screen settings, then tests the Shelly script with Node.js.
# Needs g++ (C++17). Node.js is optional: without it the Shelly script test is skipped.
#   ./run.sh              all scenarios
#   ./run.sh "Wi-Fi"      only scenarios whose name contains "Wi-Fi"
#   ./run.sh "STOP" log   ...and print the firmware's serial log
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
fw="$here/../reflow_controller"
build="$here/build"
mkdir -p "$build"
flags=(-std=c++17 -O1 -Wall -Wextra -Wno-unused-function -Wno-unused-parameter -Wno-unused-variable -x c++)
status=0

# The Arduino IDE writes a prototype for every function in a .ino file and puts
# them near the top of the sketch. A function that takes a type defined further
# down in the .ino then fails to compile there, though plain g++ accepts it. Do
# the same here (prototypes right after the last #include) and check it still
# compiles.
mkdir -p "$build/proto"
cp "$fw"/*.h "$build/proto/"
awk 'FNR == NR {
       if ($0 ~ /^[A-Za-z_][A-Za-z0-9_ :<>&*]*[ &*]+[A-Za-z_][A-Za-z0-9_]*\([^=;{]*\)[ ]*\{/) {
         line = $0; sub(/[ ]*\{.*/, "", line); protos = protos line ";\n"
       }
       if ($0 ~ /^#include/) last = FNR
       next
     }
     { print; if (FNR == last) printf "%s", protos }' \
  "$fw/reflow_controller.ino" "$fw/reflow_controller.ino" > "$build/proto/reflow_controller.ino"
if g++ "${flags[@]}" -fsyntax-only -I "$here/stubs" -I "$build/proto" "$here/host_test.cpp"; then
  echo "Arduino-style prototypes: sketch still compiles"
else
  echo "FAILED: the sketch does not compile with Arduino-style prototypes (move the type to types.h)"
  status=1
fi
echo

# Selects one board in a copy of config.h or bench_test.ino.
select_board() {
  sed -i -E -e 's|^(// )?#define BOARD_([A-Z0-9_]+)|// #define BOARD_\2|' \
            -e "s|^// #define BOARD_$1\\b|#define BOARD_$1|" "$2"
  [ "$(grep -c '^#define BOARD_' "$2")" = 1 ]
}

# Every supported board: the same sources with that board selected in a copy of
# config.h (the repo's own choice is one of them).
for board in NM_CYD_C5 CROWPANEL_28 FREENOVE_S3_35; do
  dir="$build/$board"
  mkdir -p "$dir"
  cp "$fw"/*.h "$fw"/*.ino "$dir/"
  rm -f "$dir/secrets.h"
  if ! select_board "$board" "$dir/config.h"; then
    echo "FAILED: could not select BOARD_$board in a copy of config.h"; status=1; continue
  fi
  echo
  g++ "${flags[@]}" -I "$here/stubs" -I "$dir" "$here/host_test.cpp" -o "$build/host_test_$board"
  "$build/host_test_$board" "$@" || status=1
done

# The bench sketch keeps its own copy of the pins and the display setup. Both
# copies must hold the same values (it does not support the Freenove board).
echo
for board in NM_CYD_C5 CROWPANEL_28; do
  dir="$build/bench_$board"
  mkdir -p "$dir"
  cp "$fw"/*.h "$here/../bench_test/bench_test.ino" "$dir/"
  if select_board "$board" "$dir/config.h" && select_board "$board" "$dir/bench_test.ino" \
      && g++ "${flags[@]}" -I "$here/stubs" -I "$dir" "$here/print_pins.cpp" -o "$dir/firmware_pins" \
      && g++ "${flags[@]}" -DBENCH -I "$here/stubs" -I "$dir" "$here/print_pins.cpp" -o "$dir/bench_pins" \
      && diff <("$dir/firmware_pins") <("$dir/bench_pins"); then
    echo "Bench sketch, $board: same pins as config.h"
  else
    echo "FAILED: for $board, bench_test.ino does not build or differs from config.h (< config.h, > bench sketch)"
    status=1
  fi
done
# Every "c.name = value;" of the display class, one per line, comments left out.
display_setup() {
  sed -n -e 's|//.*||' -e '/^class LGFX_NmCydC5/,/^};/p' "$1" | tr ';' '\n' \
    | sed -n -E 's/^[ ]*[a-z]\.([a-z0-9_]+)[ ]*=[ ]*(.*)$/\1 = \2/p'
}
if [ "$(display_setup "$fw/board.h" | wc -l)" -ge 40 ] \
    && diff <(display_setup "$fw/board.h") <(display_setup "$here/../bench_test/bench_test.ino"); then
  echo "Bench sketch, NM_CYD_C5: same display setup as board.h"
else
  echo "FAILED: the display setup in bench_test.ino and board.h differs (< board.h, > bench sketch)"
  status=1
fi

echo
if command -v node >/dev/null 2>&1; then
  node "$here/shelly_script_test.js" || status=1
else
  echo "Node.js not found: skipping the Shelly script test"
fi
exit $status
