// Display and touch for each supported board. The rest of the firmware draws on
// `gfx` (a LovyanGFX device, a TFT_eSPI or a full-screen TFT_eSprite; all three
// take the same drawing calls), calls displayFlush() after drawing, and reads
// touch through touchRead().
#pragma once
#include <Arduino.h>
#include <Preferences.h>
#include "config.h"

static int W = 320, H = 240;

// Fonts, by role: the built-in TFT_eSPI fonts 1 (6 x 8), 2 (16 px) and 4 (26 px).
// LovyanGFX carries the same three fonts as fonts::Font0, Font2 and Font4.

#if defined(BOARD_NM_CYD_C5)
// LovyanGFX (Library Manager, 1.3.1 or later) supports the ESP32-C5 as it comes.
// Stock TFT_eSPI does not: RockBase's own route patches four of its files, which
// this firmware avoids. Pins from RockBase's schematic and User_Setup-NM-CYD-C5.h.
// Display, touch and microSD share one SPI bus (SCK 6, MOSI 7, MISO 2).
#include <LovyanGFX.hpp>

class LGFX_NmCydC5 : public lgfx::LGFX_Device {
  lgfx::Panel_ST7789 panel_;
  lgfx::Bus_SPI bus_;
  lgfx::Light_PWM light_;
  lgfx::Touch_XPT2046 touch_;

 public:
  LGFX_NmCydC5() {
    {
      auto c = bus_.config();
      c.spi_host = SPI2_HOST;
      c.spi_mode = 0;
      c.freq_write = 20000000;          // RockBase's tested clock
      c.freq_read = 16000000;
      c.spi_3wire = false;
      c.use_lock = true;
      c.dma_channel = SPI_DMA_CH_AUTO;
      c.pin_sclk = 6;
      c.pin_mosi = 7;
      c.pin_miso = 2;
      c.pin_dc = 24;
      bus_.config(c);
      panel_.setBus(&bus_);
    }
    {
      auto c = panel_.config();
      c.pin_cs = 23;
      c.pin_rst = -1;                   // panel reset is tied to the ESP32-C5 reset
      c.pin_busy = -1;
      c.panel_width = 240;
      c.panel_height = 320;
      c.offset_x = 0;
      c.offset_y = 0;
      c.offset_rotation = 0;
      c.readable = true;
      c.invert = C5_PANEL_INVERT;
      c.rgb_order = C5_PANEL_BGR;
      c.dlen_16bit = false;
      c.bus_shared = true;              // touch and microSD are on the same bus
      panel_.config(c);
    }
    {
      auto c = light_.config();
      c.pin_bl = 25;
      c.invert = false;
      c.freq = 12000;
      c.pwm_channel = 0;
      light_.config(c);
      panel_.setLight(&light_);
    }
    {
      auto c = touch_.config();
      c.x_min = 300;                    // rough raw range; the stored calibration replaces it
      c.x_max = 3900;
      c.y_min = 300;
      c.y_max = 3900;
      c.pin_int = -1;
      c.bus_shared = true;
      c.offset_rotation = 0;
      c.spi_host = SPI2_HOST;
      c.freq = 2500000;                 // XPT2046 limit
      c.pin_sclk = 6;
      c.pin_mosi = 7;
      c.pin_miso = 2;
      c.pin_cs = 1;
      touch_.config(c);
      panel_.setTouch(&touch_);
    }
    setPanel(&panel_);
  }
};

#define FONT_TINY (&fonts::Font0)
#define FONT_TEXT (&fonts::Font2)
#define FONT_BIG  (&fonts::Font4)

static LGFX_NmCydC5 tftBase;
static LGFX_NmCydC5& gfx = tftBase;
static const int SD_CS_PIN = 10;        // microSD on the shared bus: keep it deselected

static void displayInit(Preferences& prefs, bool) {
  pinMode(SD_CS_PIN, OUTPUT);
  digitalWrite(SD_CS_PIN, HIGH);
  tftBase.init();
  tftBase.setRotation(TFT_ROTATION);
  tftBase.setBrightness(255);
  W = tftBase.width();
  H = tftBase.height();
  // Hold a finger on the screen during boot to recalibrate touch. LovyanGFX
  // calibrates in the panel's own orientation, so TFT_ROTATION can change later.
  uint16_t tx, ty, cal[8];
  bool force = tftBase.getTouch(&tx, &ty);
  prefs.begin("reflow", false);
  bool have = prefs.getBytes("tcal8", cal, sizeof(cal)) == sizeof(cal);
  if (have && !force) {
    tftBase.setTouchCalibrate(cal);
  } else {
    tftBase.fillScreen(TFT_BLACK);
    tftBase.setTextDatum(MC_DATUM);
    tftBase.setTextColor(TFT_WHITE, TFT_BLACK);
    tftBase.drawString("Touch the corners as indicated", W / 2, H / 2, FONT_TEXT);
    tftBase.calibrateTouch(cal, TFT_MAGENTA, TFT_BLACK, 15);
    prefs.putBytes("tcal8", cal, sizeof(cal));
  }
  prefs.end();
}
static void markDirty() {}
static void displayFlush() {}
static bool touchRead(uint16_t& x, uint16_t& y) { return tftBase.getTouch(&x, &y) > 0; }

#elif defined(BOARD_FREENOVE_S3_35)
// Freenove's own TFT_eSPI build (Libraries/FNK0104N in their repo) provides the
// ST77922 QSPI driver and its integrated touch. Draw into a full-screen sprite in
// PSRAM and push it to the panel, as Freenove's examples do.
#include <TFT_eSPI.h>
#define FONT_TINY 1
#define FONT_TEXT 2
#define FONT_BIG  4
#include "ST77922.h"
#include "ST77922_Touch.h"
static TFT_eSPI tftBase;
static TFT_eSprite canvas(&tftBase);
static ST77922 panel;
static ST77922_TOUCH panelTouch;
static TFT_eSPI& gfx = canvas;
static bool canvasDirty = false;

static void displayInit(Preferences&, bool) {
  panel.Init();
  panel.Set_Rotation(TFT_ROTATION);
  W = panel.Get_Width();
  H = panel.Get_Height();
  canvas.setColorDepth(16);
  if (!canvas.createSprite(W, H)) {
    Serial.println("# FATAL: no PSRAM for the frame buffer. Tools > PSRAM: OPI PSRAM");
  }
  canvas.setSwapBytes(true);
  panelTouch.init();
  panelTouch.Set_Rotation(TFT_ROTATION);
}
static void markDirty() { canvasDirty = true; }
static void displayFlush() {
  if (!canvasDirty) return;
  canvasDirty = false;
  panel.Fill_Colors(0, 0, W, H, (uint16_t*)canvas.getPointer());
}
static bool touchRead(uint16_t& x, uint16_t& y) {
  if (!panelTouch.Get_Touch()) return false;
  bool got = false;
  for (int i = 0; i < panelTouch.max_points; i++) {
    if (!got && (panelTouch.touch.x[i] > 0 || panelTouch.touch.y[i] > 0)) {
      x = panelTouch.touch.x[i]; y = panelTouch.touch.y[i]; got = true;
    }
    panelTouch.touch.x[i] = 0; panelTouch.touch.y[i] = 0;
  }
  return got;
}

#elif defined(BOARD_CROWPANEL_28)
// Stock TFT_eSPI with Elecrow's User_Setup (see README). Resistive touch via
// TFT_eSPI, calibrated once and stored in flash.
#include <TFT_eSPI.h>
#define FONT_TINY 1
#define FONT_TEXT 2
#define FONT_BIG  4
static TFT_eSPI tftBase;
static TFT_eSPI& gfx = tftBase;

static void displayInit(Preferences& prefs, bool) {
  tftBase.init();
  tftBase.setRotation(TFT_ROTATION);
  pinMode(TFT_BL, OUTPUT);
  digitalWrite(TFT_BL, HIGH);
  W = tftBase.width();
  H = tftBase.height();
  // Hold a finger on the screen during boot to recalibrate touch.
  uint16_t tx, ty, cal[5];
  bool force = tftBase.getTouch(&tx, &ty);
  prefs.begin("reflow", false);
  bool have = prefs.getBytes("tcal", cal, sizeof(cal)) == sizeof(cal);
  if (have && !force) {
    tftBase.setTouch(cal);
  } else {
    tftBase.fillScreen(TFT_BLACK);
    tftBase.setTextDatum(MC_DATUM);
    tftBase.setTextColor(TFT_WHITE, TFT_BLACK);
    tftBase.drawString("Touch the corners as indicated", W / 2, H / 2, 2);
    tftBase.calibrateTouch(cal, TFT_MAGENTA, TFT_BLACK, 15);
    prefs.putBytes("tcal", cal, sizeof(cal));
  }
  prefs.end();
}
static void markDirty() {}
static void displayFlush() {}
static bool touchRead(uint16_t& x, uint16_t& y) { return tftBase.getTouch(&x, &y); }
#endif
