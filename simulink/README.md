# Simulink demonstration

Run `build_simulink_model` once. It creates `MPSK_Transceiver_Demo.slx` with:

- random phase-index source
- configurable M-PSK mapper
- phase and carrier-frequency offset block
- correctly scaled complex AWGN
- coherent M-PSK demapper
- symbol-error comparison
- received-constellation display
- workspace logging

Then run, for example:

```matlab
run_simulink_demo(8,12,5,1e-4)
```

The Simulink model is intentionally a clean symbol-level visualization. The full report sweeps, confidence intervals, RRC filtering, fading, pilot correction, and adaptive modulation are implemented in the MATLAB experiment scripts because they are more reproducible and easier to automate there.
