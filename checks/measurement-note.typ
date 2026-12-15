#set document(title: "Current, apparent power, and ADC resolution", author: "Luong Hai Long")
#set page(paper: "a4", margin: (x: 18mm, y: 17mm))
#set text(font: "Times New Roman", size: 11pt, lang: "en", region: "US")
#set par(leading: 0.60em, spacing: 0.78em)
#let blue = rgb("#124869")
#show heading.where(level: 1): set text(font: "Arial", size: 18pt, fill: blue)
#show heading.where(level: 2): set text(font: "Arial", size: 12pt, fill: blue)
#show heading.where(level: 2): set block(above: 12pt, below: 5pt)
#let repo = "https://github.com/lhlizdabezt/ETC00085-Sensors-Measurement-Lab/tree/v1.0.3/"
#text(font: "Arial", size: 9pt, fill: blue, weight: "bold")[ETC00085    /    SENSORS AND MEASUREMENT LABORATORY]
= Current, apparent power, and ADC resolution

*Luong Hai Long* #h(1fr) December 2026 \
Based on experiments by Luong Hai Long and Nguyen Tran Gia Huy, Group 01.

#line(length: 100%, stroke: 0.6pt + blue)

== 1. What the current transformer measures

The #link(repo + "labs/lab-05b-rms-and-apparent-power")[#underline[Lab 5B sketch]] subtracts the offset channel from each signal sample. With a 5.06 V reference, a 10-bit converter, a 1 kΩ burden resistor, and a 1,000-to-1 primary-to-secondary current ratio, the primary current estimate over $N = 2024$ sample pairs is

$ I_("rms") = (1000 times 5.06 " V")/(1024 times 1000 space Omega) sqrt(1/N sum_(k=1)^N (n_(0,k) - n_(1,k))^2). $

The original sketch multiplied the RMS current by an assumed 220 V. Across the 46 displayed values in the report, the estimated apparent power averaged 12.653 VA. This corresponds to a mean primary RMS current of 57.5 mA. The original watt label overstated what the data establish. Real power requires the average of synchronized voltage and current products, or a known true power factor.

== 2. How the reference and temperature enter the reading

In #link(repo + "labs/lab-06-acs712-hall-current")[#underline[Lab 6]], a divider produces a fraction of the supply voltage. Reading that same voltage against the supply and then a calibrated internal reference cancels the unknown divider fraction. For unsaturated ADC codes and a stable supply, the two readings give

$ V_("CC") = V_("ref") times (n_("ref"))/(n_("CC")). $

In #link(repo + "labs/lab-07-ntc-temperature-compensation")[#underline[Lab 7]], a 10 kΩ resistor and a negative temperature coefficient (NTC) thermistor form a divider. A recorded 2.375 V across the thermistor with a 4.55 V reference yields 10.920 kΩ. The thermistor has a nominal resistance of 10 kΩ at 25 °C and a beta value of 3,435 K. These values give

$ T = (1/(298.15 " K") + ln(R / R_25) / B)^(-1) approx 295.89 " K" quad (22.74 degree "C"). $

== 3. Why a few millivolts matter

At that temperature the interpolated ACS712 sensitivity is 184.982 mV/A. A nominal 5 V across 68 Ω implies 73.53 mA. The corresponding change in Hall voltage spans just over three converter steps.

#align(center)[#image("adc-resolution.png", width: 90%)]
#text(size: 10pt)[*Figure 1.* Calculated voltage change relative to the zero-current output. Each step is 4.443 mV. The scale illustrates spacing and does not specify the offset’s position within an ADC code.]

The separate combined-sensor trial reported 76–84 mA near 22.4 °C. Its representative 79 mA reading exceeds the nominal current by 7.44%. Averaging 500 samples can reduce random variation. A persistent error in the 2.300 V offset still shifts the result.

#text(size: 9.5pt)[*Source material.* #link(repo + "labs")[#underline[Group 01 laboratory reports and Arduino sketches]]. For AC quantities, see #link("https://www.analog.com/media/en/training-seminars/design-handbooks/rms-dc-app-guide-sectIII.pdf#page=20")[#underline[Analog Devices, RMS to DC Conversion Application Guide, 2nd ed., Sec. III]].]
