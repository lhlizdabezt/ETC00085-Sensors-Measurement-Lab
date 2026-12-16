# v1.0.4 - Analog voltmeter range and bench reading

Three English diagrams explain the 40 kΩ multiplier, the 5.00 V reference circuit, and the ideal pointer deflection. The two-person team recorded 4.60 V, a signed error of −8.00% relative to the reference setting. The 12 V full-scale value comes from the circuit model.

The archive includes all nine public reports, editable sources, diagrams, Arduino code, and desktop checks. The C++ tests passed three simulated RMS windows and 2,048 synthetic Hall and thermistor input pairs. The original report PDFs are unchanged.

# Sensors and Measurement Laboratory v1.0.3

The Lab 5B sketch now labels the product of nominal RMS voltage and measured RMS current in volt-amperes. The [English note](https://github.com/lhlizdabezt/ETC00085-Sensors-Measurement-Lab/blob/v1.0.3/checks/measurement-note.pdf) explains the correction and shows how the expected Hall signal compares with the 10-bit ADC step.

The C++17 tests passed three RMS windows and 2,048 Hall and thermistor input pairs on synthetic samples. Four sketches compiled to object files for the ATmega328P. The tests do not establish hardware accuracy.

# Sensors and Measurement Laboratory v1.0.2

Published the Lab 1 analog multimeter report and an archive of the public course materials.

# Sensors and Measurement Laboratory v1.0.1

- Added an English circuit diagram and the voltage-ratio calculation for Lab 1.
- Documented the distinction between the nominal extended range and the 5 V bench check.

The release retains the nine public report editions and the original Arduino sketches.
