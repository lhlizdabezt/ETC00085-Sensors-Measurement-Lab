// Lab 5B. Estimate apparent power from the current transformer and nominal voltage.
#include <math.h>

const float VREF = 5.06f;
const int PIN_SIGNAL = A0;
const int PIN_OFFSET = A1;
const int N = 2024;
const float BURDEN_OHMS = 1000.0f;
const float CURRENT_RATIO = 1000.0f;
const float NOMINAL_RMS_V = 220.0f;

double sumIs2 = 0.0;
int n = 0;

void setup() {
  Serial.begin(115200);
  analogReference(DEFAULT);
}

void loop() {
  const int signal = analogRead(PIN_SIGNAL);
  const int offset = analogRead(PIN_OFFSET);
  const float volts = VREF * ((signal - offset) / 1024.0f);
  const float secondary = volts / BURDEN_OHMS;
  sumIs2 += (double)secondary * secondary;
  ++n;
  if (n < N) {
    return;
  }

  const float secondaryRms = (float)sqrt(sumIs2 / N);
  const float primaryRms = secondaryRms * CURRENT_RATIO;
  // Real power would require synchronized voltage data or the true power factor.
  const float apparentVA = NOMINAL_RMS_V * primaryRms;
  Serial.print("Is_RMS(mA)=");
  Serial.print(secondaryRms * 1000.0f, 3);
  Serial.print("; Ip_RMS(A)=");
  Serial.print(primaryRms, 4);
  Serial.print("; S_est(VA)=");
  Serial.println(apparentVA, 3);

  sumIs2 = 0.0;
  n = 0;
}
