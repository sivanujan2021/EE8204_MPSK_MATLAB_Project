# MATLAB conversion changelog

## Version 1.0

- Converted the supplied M-PSK research project into a structured MATLAB package.
- Added manual cyclic Gray mapping and coherent demodulation.
- Added AWGN, Rayleigh, and Rician channel functions.
- Added RRC pulse shaping, matched filtering, PSD, EVM, PAPR, and timing-offset analysis.
- Added distributed-pilot CFO/phase correction.
- Corrected the real-passband sign to `I*cos(wt) - Q*sin(wt)`.
- Used precise terminology for static 45-degree-rotated QPSK.
- Added an actual SNR-driven adaptive-modulation extension.
- Added validation tests and a Simulink model builder.
