// LovyanGFX stub for the NM-CYD-C5 build: just the classes and config fields that
// board.h and the bench sketch use, on top of the TFT_eSPI stub (same text-box recording, same font
// widths: LovyanGFX's Font0/Font2/Font4 are TFT_eSPI's fonts 1, 2 and 4).
#pragma once
#include "TFT_eSPI.h"

#define SPI2_HOST 1
#define SPI_DMA_CH_AUTO 3
#ifndef TFT_BLUE
#define TFT_BLUE 0x001F
#endif

namespace lgfx {
struct IFont { int id; };
namespace fonts {
inline const IFont Font0{1}, Font2{2}, Font4{4};
}

struct Bus_SPI {
  struct config_t {
    int spi_host, spi_mode, dma_channel;
    uint32_t freq_write, freq_read;
    bool spi_3wire, use_lock;
    int pin_sclk, pin_mosi, pin_miso, pin_dc;
  } cfg{};
  config_t config() const { return cfg; }
  void config(const config_t& c) { cfg = c; }
};
struct Light_PWM {
  struct config_t { int pin_bl, pwm_channel; uint32_t freq; bool invert; } cfg{};
  config_t config() const { return cfg; }
  void config(const config_t& c) { cfg = c; }
};
struct Touch_XPT2046 {
  struct config_t {
    uint32_t freq;
    int x_min, x_max, y_min, y_max, pin_int, offset_rotation, spi_host, pin_sclk, pin_mosi, pin_miso, pin_cs;
    bool bus_shared;
  } cfg{};
  config_t config() const { return cfg; }
  void config(const config_t& c) { cfg = c; }
};
struct Panel_ST7789 {
  struct config_t {
    int pin_cs, pin_rst, pin_busy, panel_width, panel_height, offset_x, offset_y, offset_rotation;
    bool readable, invert, rgb_order, dlen_16bit, bus_shared;
  } cfg{};
  config_t config() const { return cfg; }
  void config(const config_t& c) { cfg = c; }
  void setBus(Bus_SPI*) {}
  void setLight(Light_PWM*) {}
  void setTouch(Touch_XPT2046*) {}
};

struct LGFX_Device : TFT_eSPI {
  using TFT_eSPI::drawString;
  using TFT_eSPI::textWidth;
  void setPanel(Panel_ST7789*) {}
  void setBrightness(uint8_t) {}
  void fillCircle(int, int, int, uint16_t) {}
  void drawString(const char* s, int x, int y, const IFont* f) { TFT_eSPI::drawString(s, x, y, f->id); }
  int textWidth(const char* s, const IFont* f) { return TFT_eSPI::textWidth(s, f->id); }
  void drawNumber(long, int, int, const IFont*) {}
  int getTouch(uint16_t* x, uint16_t* y) { return TFT_eSPI::getTouch(x, y) ? 1 : 0; }
  void setTouchCalibrate(uint16_t*) {}
  void calibrateTouch(uint16_t* cal, uint16_t, uint16_t, int) { for (int i = 0; i < 8; i++) cal[i] = (uint16_t)(300 + i); }
};
}  // namespace lgfx

using namespace lgfx;
