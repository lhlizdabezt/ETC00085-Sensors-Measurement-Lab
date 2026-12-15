// Native C++17 harness for the Lab 5B and integrated Lab 7 Arduino sketches.
// No serial device or power source is involved.
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
#include <math.h>

using byte = unsigned char;
constexpr int A0 = 0, A1 = 1, DEFAULT = 1;
std::array<int, 2> codes{};
std::array<int, 2> reads{};

void analogReference(int) {}
void delay(int) {}
int analogRead(int pin) {
    ++reads.at(pin);
    return codes.at(pin);
}

struct FakeSerial {
    std::string labels;
    std::vector<double> values;

    void begin(int) {}
    void print(const char *label) { labels += label; }
    void print(float value, int) { values.push_back(value); }
    void println(float value, int digits) { print(value, digits); }
    void println(const char *label) { print(label); }
} Serial;

namespace rms {
#include "../labs/lab-05b-rms-and-apparent-power/Arduino_RMS_CongSuat/Arduino_RMS_CongSuat.ino"
}
namespace hall {
#include "../labs/lab-07-ntc-temperature-compensation/code_bai7_chu_thich.ino"
}
#undef VREF

void check(bool ok, const char *detail) {
    if (!ok) throw std::runtime_error(detail);
}

void test_rms(int amplitude) {
    Serial = {};
    reads = {};
    for (int i = 0; i < 2024; ++i) {
        // Two polarities, with the same offset on the two channels.
        codes = {510 + (i % 2 == 0 ? amplitude : -amplitude), 510};
        rms::loop();
        if (i < 2023) check(Serial.values.empty(), "Premature result");
    }
    const double primary = 5.06 * amplitude / 1024;
    check(reads[A0] == 2024 && reads[A1] == 2024, "Unexpected sample count");
    check(Serial.values.size() == 3, "Missing RMS fields");
    check(std::abs(Serial.values.at(0) - primary) < 1e-6, "Secondary mA");
    check(std::abs(Serial.values.at(1) - primary) < 1e-6, "Primary A");
    check(std::abs(Serial.values.at(2) - 220 * primary) < 1e-4, "Apparent VA");
    check(Serial.labels.find("S_est(VA)") != std::string::npos, "Wrong power unit");
    check(rms::n == 0 && rms::sumIs2 == 0, "Window did not reset");
}

void test_hall(int ntc, int adc) {
    Serial = {};
    reads = {};
    codes = {adc, ntc};
    hall::loop();
    check(reads[A1] == 501, "A1 must discard one conversion before averaging");
    if (ntc == 0 || ntc == 1023) {
        check(Serial.values.empty() && reads[A0] == 0, "NTC rail accepted");
        return;
    }
    const double temp = 1 / (1 / 298.15 + std::log(ntc / (1024.0 - ntc)) / 3435) - 273.15;
    if (temp < -25 || temp > 150) {
        check(Serial.values.empty() && reads[A0] == 0, "Temperature out of range");
        return;
    }
    const double gain = temp < 25 ? 181.7 + (temp + 40) * 3.4 / 65
                      : temp < 85 ? 185.1 + (temp - 25) * 0.9 / 60
                                  : 186 - (temp - 85) * 1.3 / 65;
    const double current = std::abs(4.55 * adc / 1024 - 2.3) * 1000 / gain;
    check(reads[A0] == 501, "A0 must discard one conversion before averaging");
    check(Serial.values.size() == 6, "Missing Hall fields");
    check(std::abs(Serial.values.at(2) - temp) < 1e-4, "Temperature");
    check(std::abs(Serial.values.at(4) - gain) < 1e-4, "Gain interpolation");
    check(std::abs(Serial.values.at(5) - current) < 1e-5, "Current magnitude");
}

int main() {
    rms::setup();
    for (int amplitude : {12, 0, 33}) test_rms(amplitude);
    hall::setup();
    for (int code = 0; code <= 1023; ++code) {
        test_hall(code, 514);
        test_hall(code, 521);
    }
    std::cout << "Passed 3 RMS windows and 2048 Hall/NTC input pairs.\n";
}
