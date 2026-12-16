<p align="center">
  <img src="assets/course-hero.svg" alt="ETC00085 Sensors and Measurement Laboratory academic portfolio" width="100%" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/status-public%20lab%20portfolio-2563eb?style=flat-square" alt="Public laboratory portfolio status" />
  <img src="https://img.shields.io/badge/reports-9-0f766e?style=flat-square" alt="Nine report editions" />
  <img src="https://img.shields.io/badge/Arduino-C%2B%2B-334155?style=flat-square&logo=arduino" alt="Arduino C++" />
  <img src="https://img.shields.io/badge/typesetting-Typst-f59e0b?style=flat-square" alt="Typst reports" />
</p>

# ETC00085 | Sensors and Measurement Laboratory

Our two-person team measured voltage, current, light, and temperature at the University of Science, Vietnam National University Ho Chi Minh City. The nine lab reports retain the original course language. An [English measurement note](checks/measurement-note.pdf) explains the current transformer and Hall sensor calculations.

## From a current sample to a power estimate

The [Lab 5B sketch](labs/lab-05b-rms-and-apparent-power/Arduino_RMS_CongSuat/Arduino_RMS_CongSuat.ino) subtracts the offset channel and calculates RMS current over 2,024 sample pairs. Multiplying by an assumed 220 V gives estimated apparent power. Read the original report's 12.653 figure as **12.653 VA**. Its watt label would require a power factor of one.

![The expected 13.60 mV Hall output change spans just over three ADC steps](checks/adc-resolution.png)

In Lab 7, the nominal 68 Ω load draws 73.53 mA at 5 V. At 22.74 °C the expected Hall voltage change spans only 3.06 ADC steps. The [desktop tests](checks/) exercise the original temperature calculation and the revised RMS sketch with synthetic samples.

## Laboratory index

The [latest release](https://github.com/lhlizdabezt/ETC00085-Sensors-Measurement-Lab/releases/latest) bundles the nine rebuilt reports, their Typst sources, and the Arduino sketches.

| Lab | Topic | Report | Source and code |
|---:|---|---|---|
| 1 | Analog multimeter scales and range extension | [PDF](labs/lab-01-analog-multimeter/report.pdf) | [Typst](labs/lab-01-analog-multimeter/report.typ) |
| 2 | LM317 adjustable DC supply | [PDF](labs/lab-02-lm317-dc-supply/report.pdf) | [Typst](labs/lab-02-lm317-dc-supply/report.typ) |
| 3 | LDR resistance and illuminance estimation | [PDF](labs/lab-03-ldr-light-sensor/report.pdf) | [Typst](labs/lab-03-ldr-light-sensor/report.typ) |
| 4 | Phototransistor response | [PDF](labs/lab-04-phototransistor/report.pdf) | [Typst](labs/lab-04-phototransistor/report.typ) |
| 5 | AC current transformer | [PDF](labs/lab-05-ac-current-transformer/report.pdf) | [Typst](labs/lab-05-ac-current-transformer/report.typ) |
| 5B | RMS voltage, current and apparent power | [PDF](labs/lab-05b-rms-and-apparent-power/report.pdf) | [Typst and Arduino](labs/lab-05b-rms-and-apparent-power) |
| 6 | ACS712 Hall-effect current sensor | [PDF](labs/lab-06-acs712-hall-current/report.pdf) | [Typst](labs/lab-06-acs712-hall-current/report.typ) |
| 7 | NTC temperature compensation for ACS712 | [PDF](labs/lab-07-ntc-temperature-compensation/report.pdf) | [Typst and Arduino](labs/lab-07-ntc-temperature-compensation) |
| 8 | Measurement review | [PDF](labs/lab-08-review/report.pdf) | [Typst](labs/lab-08-review/report.typ) |

## Measurement progression

| Stage | What is measured | Main engineering concern |
|---|---|---|
| Instrument reading | Analog scale, DC voltage and resistance | Range, scale interpretation and loading |
| Signal conditioning | LM317 and optical sensor dividers | Operating point, tolerance and transfer function |
| AC measurement | Current transformer and RMS processing | Waveform sampling, RMS definition and apparent power |
| Integrated sensing | ACS712 and NTC | Offset, ADC resolution, temperature dependence and propagated uncertainty |

## Extending the 10 V range to 12 V

![A 40 kOhm series resistor connects a DC source to the 10 V range of an analog voltmeter with a 200 kOhm input](assets/multimeter-range-extension.svg)

The meter sensitivity is 20 kΩ/V, so its input resistance on the 10 V DC range is 200 kΩ. The [39 kΩ and 1 kΩ resistors](labs/lab-01-analog-multimeter/assets/bo_dien_tro_rs.svg) in series raise the total to 240 kΩ. The same 50 µA full-scale current now corresponds to 12 V.

![At 5.00 V the predicted pointer position changes from 25.00 divisions to 20.83 divisions on a 50-division scale.](labs/lab-01-analog-multimeter/assets/vom_scale.svg)

The [5.00 V example](labs/lab-01-analog-multimeter/assets/mach_mo_rong_vom.svg) predicts the ideal deflection. The [team’s bench result](labs/lab-01-analog-multimeter/report.pdf) was 4.60 V on the extended range, a signed error of −8.00% relative to the supply setting. The team did not test the 12 V endpoint.


## Public report editions

The original bench photographs include student ID cards. The public reports protect the students’ privacy in four ways.

- They omit the original photographs.
- Typst inserts a notice at each photo location.
- The diagrams, calculations, code, captions, and author names remain.
- Student ID numbers are absent from both the reports and the editable sources.

The original private course submissions remain outside the repository. See [NOTICE.md](NOTICE.md).

## Build the reports

Install [Typst](https://typst.app/open-source/), clone the repository and compile any lab from the repository root:

```bash
git clone https://github.com/lhlizdabezt/ETC00085-Sensors-Measurement-Lab.git
cd ETC00085-Sensors-Measurement-Lab
typst compile --root . labs/lab-07-ntc-temperature-compensation/report.typ \
  lab-07-rebuilt.pdf
```

`public-image.typ` implements the public-edition policy. Safe SVG diagrams render normally; raster-image calls render a privacy placeholder. Some reports use Typst preview packages and require network access the first time they compile.

## Run the Arduino sketches

1. Open each sketch separately in Arduino IDE. For Lab 7, put each `.ino` file in its own folder named after the file without the extension. The two programs each define `setup()` and `loop()`.
2. Select the board used in the report, normally Arduino Nano for the laboratory measurements.
3. Check the analog reference, ADC width, sensor supply and serial baud rate against the report before uploading.
4. Record instrument range, resolution, sensor offset and calibration conditions with every result.
5. Compare the serial result with an independent bench instrument; do not treat code output alone as validation.

The available sketches cover secondary-voltage measurement, RMS/apparent-power analysis, NTC temperature conversion and temperature-compensated ACS712 current estimation.

## Reproducibility checklist

- Verify the circuit is de-energized before changing wiring.
- Confirm the meter mode and jack positions before contact with the circuit.
- Record component tolerance and instrument resolution.
- Use the correct RMS definition for nonsinusoidal signals.
- Measure the ACS712 zero-current offset on the actual board.
- Calibrate the NTC divider and sensor sensitivity for the working temperature range.
- Keep observed, calculated and assumed values distinct in the report.

## Authors and course context

- **Luong Hai Long**
- **Nguyen Tran Gia Huy**
- **Instructor:** Le Trung Khanh, M.Sc.
- **Class:** 24DTV_DK1A, Group 01

## Frequently asked questions

**Are these reports an answer key?**  
The reports document one group’s measurements, assumptions, and apparatus. Compare the results with measurements from your setup.

**Why are the photographs missing?**  
The original photographs contain student identity cards. The public editions preserve the captions and replace the photos with notices.

**Can I reuse the code directly?**  
Use it as an academic reference. Check the board, voltage reference, ADC resolution, pin mapping and calibration constants first.

## Contact

**Luong Hai Long** - [GitHub](https://github.com/lhlizdabezt) - [LinkedIn](https://www.linkedin.com/in/lhlizdabezt) - [Work email](mailto:luonghailong.work@gmail.com)
