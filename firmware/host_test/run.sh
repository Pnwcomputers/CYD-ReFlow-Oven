#!/usr/bin/env bash
# Builds the real firmware for the PC and runs it against a simulated oven and
# Shelly, once per supported board (NM-CYD-C5, CrowPanel 2.8, Freenove 3.5"), then tests the Shelly script with Node.js.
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

# Every supported board: the same sources with that board selected in a copy of
# config.h (the repo's own choice is one of them).
for board in NM_CYD_C5 CROWPANEL_28 FREENOVE_S3_35; do
  dir="$build/$board"
  mkdir -p "$dir"
  cp "$fw"/*.h "$fw"/*.ino "$dir/"
  rm -f "$dir/secrets.h"
  sed -i -E -e 's|^(// )?#define BOARD_([A-Z0-9_]+)|// #define BOARD_\2|' \
            -e "s|^// #define BOARD_${board}\\b|#define BOARD_${board}|" "$dir/config.h"
  if [ "$(grep -c '^#define BOARD_' "$dir/config.h")" != 1 ]; then
    echo "FAILED: could not select BOARD_$board in a copy of config.h"; status=1; continue
  fi
  echo
  g++ "${flags[@]}" -I "$here/stubs" -I "$dir" "$here/host_test.cpp" -o "$build/host_test_$board"
  "$build/host_test_$board" "$@" || status=1
done

echo
if command -v node >/dev/null 2>&1; then
  node "$here/shelly_script_test.js" || status=1
else
  echo "Node.js not found: skipping the Shelly script test"
fi
exit $status
