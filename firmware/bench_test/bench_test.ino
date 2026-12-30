// Bench test: SSR drive + MAX6675 over USB serial (115200 baud), plus a screen
// and touch check on the NM-CYD-C5. Run it on USB power with NO mains connected.
//
// Pick the board (same choice as firmware/reflow_controller/config.h):
#define BOARD_NM_CYD_C5      // RockBase NM-CYD-C5 (what the "NerdMiner 2.8" pack ships)
// #define BOARD_CROWPANEL_28 // Elecrow CrowPanel 2.8
//
// Serial commands:
//   1  SSR on for 3 s (auto-off)     0  SSR off now
//   t  toggle temperature streaming (every 500 ms)
//   s  status: SSR pin level, last temperature
//
// ---------------------------------------------------------------------------
// NM-CYD-C5 wiring (1.25 mm 4-pin connectors CN1 and P1 on the board's long edge):
//   CN1 pin 1 3.3V -> MAX6675 VCC     pin 2 IO9 <- MAX6675 SO
//       pin 3 IO8  -> MAX6675 CS      pin 4 GND -> MAX6675 GND
//   P1  pin 1 IO4  -> MAX6675 SCK     pin 2 IO8: not connected (same pin as CN1 pin 3)
//       pin 3 IO26 -> SSR T3 (+)      pin 4 GND -> SSR T4 (-)
// The SSR is active-high: on = IO26 driven HIGH (3.3 V), off = driven LOW. Through
// reset and boot IO26 floats and the SSR input holds it at 0 V.
// Arduino IDE: board "ESP32C5 Dev Module", USB CDC On Boot: Disabled, and plug the
// USB cable into the port marked USB-UART. Libraries: LovyanGFX (Library Manager).
// The screen shows red / green / blue bars and the word TOP; touch draws dots.
// Touch is not calibrated here, so the dots may sit off or mirrored: this only
// checks that touch answers. The reflow sketch calibrates it on first boot.
//
// CrowPanel 2.8 wiring:
//   J7 GPIO_D  pin 2 IO32 -> SSR T4 (-)     pin 3 3V3 -> SSR T3 (+)    pins 1, 4: not connected
//   J6 IIC     pin 1 IO21 -> MAX6675 CS     pin 2 IO22 -> MAX6675 SCK
//              pin 3 3V3  -> MAX6675 VCC    pin 4 GND  -> MAX6675 GND
//   J10 UART1  pin 1 IO16 <- MAX6675 SO     pins 2-4: not connected
// The SSR is active-low: off = pin released (INPUT, the board's 1 kOhm pull-up
// holds IO32 at 3.3 V so both SSR inputs sit at 3.3 V); on = OUTPUT LOW.
// In the Arduino-ESP32 core, digitalWrite() on a pin pinMode() has not set up
// is ignored, and pinMode() sets no level, so the pin is never driven HIGH here.
// Arduino IDE: board "ESP32 Dev Module". No screen check on this board.

#include <Arduino.h>
#include <math.h>

#if defined(BOARD_NM_CYD_C5)
#include "driver/gpio.h"
static const int SSR_PIN = 26;
static const bool SSR_ACTIVE_LOW = false;
static const int TC_CS = 8;
static const int TC_SCK = 4;
static const int TC_SO = 9;
// The pins above and these three: keep in step with config.h (host_test/run.sh compares them).
static const uint8_t TFT_ROTATION = 1;
#define C5_PANEL_INVERT false
#define C5_PANEL_BGR    false
#define HAVE_SCREEN_CHECK 1

// Same display setup as firmware/reflow_controller/board.h, in the same order (run.sh compares the two).
#include <LovyanGFX.hpp>
class LGFX_NmCydC5 : public lgfx::LGFX_Device {
  lgfx::Panel_ST7789 panel_;
  lgfx::Bus_SPI bus_;
  lgfx::Light_PWM light_;
  lgfx::Touch_XPT2046 touch_;

 public:
  LGFX_NmCydC5() {
    auto b = bus_.config();
    b.spi_host = SPI2_HOST; b.spi_mode = 0; b.freq_write = 20000000; b.freq_read = 16000000;
    b.spi_3wire = false; b.use_lock = true; b.dma_channel = SPI_DMA_CH_AUTO;
    b.pin_sclk = 6; b.pin_mosi = 7; b.pin_miso = 2; b.pin_dc = 24;
    bus_.config(b);
    panel_.setBus(&bus_);
    auto p = panel_.config();
    p.pin_cs = 23; p.pin_rst = -1; p.pin_busy = -1;
    p.panel_width = 240; p.panel_height = 320; p.offset_x = 0; p.offset_y = 0; p.offset_rotation = 0;
    p.readable = true; p.invert = C5_PANEL_INVERT; p.rgb_order = C5_PANEL_BGR;
    p.dlen_16bit = false; p.bus_shared = true;
    panel_.config(p);
    auto l = light_.config();
    l.pin_bl = 25; l.invert = false; l.freq = 12000; l.pwm_channel = 0;
    light_.config(l);
    panel_.setLight(&light_);
    auto t = touch_.config();
    t.x_min = 300; t.x_max = 3900; t.y_min = 300; t.y_max = 3900; t.pin_int = -1; t.bus_shared = true;
    t.offset_rotation = 0; t.spi_host = SPI2_HOST; t.freq = 2500000;
    t.pin_sclk = 6; t.pin_mosi = 7; t.pin_miso = 2; t.pin_cs = 1;
    touch_.config(t);
    panel_.setTouch(&touch_);
    setPanel(&panel_);
  }
};
static LGFX_NmCydC5 tft;

#elif defined(BOARD_CROWPANEL_28)
static const int SSR_PIN = 32;
static const bool SSR_ACTIVE_LOW = true;
static const int TC_CS = 21;
static const int TC_SCK = 22;
static const int TC_SO = 16;
#define HAVE_SCREEN_CHECK 0
#else
#error "Pick a board at the top of bench_test.ino"
#endif

static const uint32_t SSR_TEST_MS = 3000;

static bool ssrIsOn = false;
static uint32_t ssrOnAt = 0;
static bool streaming = false;
static uint32_t lastRead = 0;
static float lastTemp = NAN;

void ssrOff() {
  if (SSR_ACTIVE_LOW) {
    pinMode(SSR_PIN, INPUT);              // released: on-board pull-up -> SSR sees 0 V
  } else {
    pinMode(SSR_PIN, OUTPUT);
    digitalWrite(SSR_PIN, LOW);
  }
  ssrIsOn = false;
}

void ssrOn() {
  pinMode(SSR_PIN, OUTPUT);
  if (SSR_ACTIVE_LOW) {
    digitalWrite(SSR_PIN, LOW);
  } else {
#if defined(BOARD_NM_CYD_C5)
    gpio_set_drive_capability((gpio_num_t)SSR_PIN, GPIO_DRIVE_CAP_3);  // strongest source
#endif
    digitalWrite(SSR_PIN, HIGH);
  }
  ssrIsOn = true;
  ssrOnAt = millis();
}

static uint8_t tcReadByte() {
  uint8_t d = 0;
  for (int i = 7; i >= 0; i--) {
    digitalWrite(TC_SCK, LOW);
    delayMicroseconds(10);
    if (digitalRead(TC_SO)) d |= (uint8_t)(1u << i);
    digitalWrite(TC_SCK, HIGH);
    delayMicroseconds(10);
  }
  return d;
}

// Returns degrees C, or NAN if the thermocouple input is open (bit D2) or the
// data line is stuck (all ones or all zeros: check the SO, SCK and CS wires).
// The MAX6675 needs up to 0.22 s per conversion: call no faster than every 250 ms.
float tcRead() {
  digitalWrite(TC_CS, LOW);
  delayMicroseconds(10);
  uint16_t v = (uint16_t)tcReadByte() << 8;
  v |= tcReadByte();
  digitalWrite(TC_CS, HIGH);
  digitalWrite(TC_SCK, LOW);
  if (v == 0xFFFF || v == 0x0000) return NAN;   // SO stuck high or low: wiring fault
  if (v & 0x8000) return NAN;                   // dummy sign bit must be 0
  if (v & 0x4) return NAN;                      // open thermocouple
  return (v >> 3) * 0.25f;
}

void printStatus() {
  if (ssrIsOn) {
    Serial.printf("SSR ON (IO%d)\n", SSR_PIN);
  } else {
    Serial.printf("SSR off; IO%d reads %d (expect %d)\n", SSR_PIN, digitalRead(SSR_PIN),
                  SSR_ACTIVE_LOW ? 1 : 0);
  }
  if (isnan(lastTemp)) Serial.println("Temperature: no reading / thermocouple open");
  else Serial.printf("Temperature: %.2f C\n", lastTemp);
}

#if HAVE_SCREEN_CHECK
// Red, green and blue bars with their names, and TOP at the top edge. If the
// names don't match the colours, or the background is white, see the firmware
// README ("Screen check"). Touch draws a dot (uncalibrated).
static void screenCheck() {
  tft.init();
  tft.setRotation(TFT_ROTATION);
  tft.setBrightness(255);
  tft.fillScreen(TFT_BLACK);
  int w = tft.width(), h = tft.height(), bw = w / 3;
  tft.fillRect(0, 40, bw, h - 80, TFT_RED);
  tft.fillRect(bw, 40, bw, h - 80, TFT_GREEN);
  tft.fillRect(2 * bw, 40, w - 2 * bw, h - 80, TFT_BLUE);
  tft.setTextDatum(MC_DATUM);
  tft.setTextColor(TFT_WHITE, TFT_BLACK);
  tft.drawString("TOP", w / 2, 20, &fonts::Font4);
  tft.drawString("touch the screen: yellow dots appear", w / 2, h - 20, &fonts::Font2);
  tft.setTextColor(TFT_WHITE);
  tft.drawString("RED", bw / 2, h / 2, &fonts::Font4);
  tft.drawString("GREEN", bw + bw / 2, h / 2, &fonts::Font4);
  tft.drawString("BLUE", 2 * bw + bw / 2, h / 2, &fonts::Font4);
}
#endif

void setup() {
  ssrOff();                       // first: SSR off
  pinMode(TC_CS, OUTPUT);
  digitalWrite(TC_CS, HIGH);
  pinMode(TC_SCK, OUTPUT);
  digitalWrite(TC_SCK, LOW);
  pinMode(TC_SO, INPUT);
  Serial.begin(115200);
  delay(300);
#if HAVE_SCREEN_CHECK
  pinMode(10, OUTPUT);            // microSD chip select (shared bus): keep it deselected
  digitalWrite(10, HIGH);
  screenCheck();
#endif
  Serial.println("\nBench test: 1 = SSR 3 s, 0 = off, t = temp stream, s = status");
  lastTemp = tcRead();
  lastRead = millis();
  printStatus();
}

void loop() {
  if (ssrIsOn && millis() - ssrOnAt >= SSR_TEST_MS) {
    ssrOff();
    Serial.println("SSR auto-off");
  }
  while (Serial.available()) {
    char c = (char)Serial.read();
    if (c == '1') { ssrOn(); Serial.println("SSR ON (3 s) - measure T3-T4 now"); }
    else if (c == '0') { ssrOff(); Serial.println("SSR off"); }
    else if (c == 't') { streaming = !streaming; Serial.printf("streaming %s\n", streaming ? "on" : "off"); }
    else if (c == 's') printStatus();
  }
  if (millis() - lastRead >= 500) {
    lastRead = millis();
    lastTemp = tcRead();
    if (streaming) {
      if (isnan(lastTemp)) Serial.println("T: no reading / open");
      else Serial.printf("T: %.2f C\n", lastTemp);
    }
  }
#if HAVE_SCREEN_CHECK
  uint16_t x, y;
  if (tft.getTouch(&x, &y)) tft.fillCircle(x, y, 3, TFT_YELLOW);
#endif
}
