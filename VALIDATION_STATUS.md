# Validation status

The project was generated and statically reviewed in an environment without MATLAB or Simulink. Therefore, the `.m` files and the Simulink model-builder script could not be executed here.

The package includes `tests/run_all_tests.m` to verify:

- cyclic Gray adjacency
- modulator/demodulator round trips
- AWGN variance scaling
- BPSK/QPSK theoretical reference values
- the real-passband I/Q sign convention
- RRC symmetry and unit-energy normalization

Run the following first in MATLAB:

```matlab
startup
run_all_tests
```

Then run:

```matlab
run_quick
```

If a MATLAB-release-specific issue appears, use the exact error message and file/line number to make the required compatibility adjustment before the final report run.
