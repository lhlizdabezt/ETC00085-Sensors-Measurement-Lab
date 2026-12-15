# Check the current measurements

The [measurement note](measurement-note.pdf) follows the 2,024-sample RMS window, the supply reference check, and the temperature correction for the Hall sensor. The [editable note](measurement-note.typ) uses the original group reports as its source. Its diagram shows a calculated voltage difference.

![A 13.60 mV signal spans 3.06 nominal steps on a 10-bit ADC](adc-resolution.png)

## Run the desktop tests

Use a C++17 compiler. From the repository root, run the two commands below. In Windows PowerShell, run `.\check-sensors.exe` for the second command.

```sh
g++ -std=c++17 -Wall -Wextra -pedantic checks/sensors.cpp -o check-sensors
./check-sensors
```

The [test program](sensors.cpp) includes both Arduino sketches directly. It supplies synthetic ADC readings and records each serial print call. A passing run reports three RMS windows and 2,048 Hall and thermistor input pairs.

1. The RMS inputs alternate in sign around a common offset. Three successive windows use amplitudes of 12, 0, and 33 ADC counts. The zero window exposes any accumulation left over from the first window.
2. The Hall test pairs each 10-bit thermistor code with Hall codes 514 and 521. These are on opposite sides of the 2.300 V zero-current offset. At valid temperatures, the check compares the magnitude with interpolation from the report's four reference points.
3. Rail codes and temperatures outside the sketch's −25 to 150 °C range must return before reading the Hall channel. Each accepted channel discards the first sample and averages 500 readings.

## Rebuild the figure and note

Run `python checks/resolution.py` with Matplotlib 3.6 or newer. Then run `typst compile checks/measurement-note.typ` with Arial and Times New Roman installed.

## Interpret the results

Why does the sketch report volt-amperes? The code assumes 220 V RMS and measures only the current waveform. To estimate active power from apparent power, the true power factor must also be known. The historical report retains the original watt label. Use the correction in the note when interpreting its table.

Can these tests establish sensor accuracy? They test arithmetic and output behavior on a desktop compiler. The test inputs omit real converter noise, component tolerances, serial timing, and calibration drift.
