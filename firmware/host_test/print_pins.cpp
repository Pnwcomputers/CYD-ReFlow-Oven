// Prints the pins and screen settings of one sketch, one per line, so that
// run.sh can compare the bench sketch with the real firmware. Built twice per
// board: with -DBENCH from bench_test.ino, without it from config.h.
#ifdef BENCH
#include "bench_test.ino"
#else
#include <stdio.h>
#include "config.h"
#endif

int main() {
  printf("SSR_PIN %d\nSSR_ACTIVE_LOW %d\nTC_CS %d\nTC_SCK %d\nTC_SO %d\n", SSR_PIN, SSR_ACTIVE_LOW ? 1 : 0, TC_CS,
         TC_SCK, TC_SO);
#if defined(BOARD_NM_CYD_C5)                    // the only board whose bench sketch uses the screen
  printf("TFT_ROTATION %d\nC5_PANEL_INVERT %d\nC5_PANEL_BGR %d\n", TFT_ROTATION, C5_PANEL_INVERT ? 1 : 0,
         C5_PANEL_BGR ? 1 : 0);
#endif
}
