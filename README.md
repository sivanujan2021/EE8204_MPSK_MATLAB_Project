# EE8204 M-PSK MATLAB/Simulink Project

**Project title:** Design, Simulation, and Performance Evaluation of Coherent M-PSK Modulation Schemes under Practical Channel Impairments

This is a complete MATLAB conversion and refinement of the supplied Python M-PSK project. It implements BPSK, QPSK, 8-PSK, and 16-PSK using manual MATLAB algorithms so that the important communication-system operations remain visible and explainable.

## Included analyses

- Cyclic Gray and natural-binary PSK mapping
- BPSK, statically rotated QPSK, 8-PSK, and 16-PSK
- Ideal constellation geometry and minimum Euclidean distance
- AWGN BER/SER simulation with Wilson confidence intervals
- Theoretical BER/SER comparison
- RRC pulse shaping and matched filtering
- Eye diagrams, EVM, and pulse-shaped BER
- Equalized and unequalized flat Rayleigh fading
- Normalized carrier phase-offset sensitivity
- Distributed-pilot carrier-frequency/phase estimation and correction
- Timing-offset sensitivity
- Fixed-bit-rate and fixed-symbol-rate PSD comparisons
- Occupied bandwidth and PAPR
- Gray-versus-binary mapping comparison
- Spectral-efficiency versus required-SNR design trade-off
- **Optional real adaptive-modulation extension** selecting BPSK/QPSK/8-PSK/16-PSK from channel SNR and a BER target
- Automated validation tests
- A Simulink model builder and demonstration runner

## Software requirements

- MATLAB R2021b or later is recommended.
- The script-based project uses base MATLAB only.
- Simulink is needed only for the graphical model.
- Communications Toolbox is **not required** for the supplied scripts or model builder.

## Quick start

1. Extract the project.
2. Open MATLAB in the project root.
3. Run:

```matlab
startup
run_quick
```

The quick run creates a timestamped folder under `results/` with figures, CSV tables, and MAT files.

For the report-quality run:

```matlab
run_full
```

To run the validation suite:

```matlab
startup
run_all_tests
```

## Simulink model

Create and run the model with:

```matlab
startup
build_simulink_model
run_simulink_demo
```

`build_simulink_model.m` creates `simulink/MPSK_Transceiver_Demo.slx`. The model uses standard Simulink blocks and MATLAB Function blocks.

## Important interpretation notes

1. QPSK uses one fixed 45-degree rotation so both I and Q components are bipolar. This does not change coherent BER/SER, but it is **not** alternating-constellation pi/4-QPSK.
2. The Rayleigh equalized experiment assumes perfect instantaneous channel knowledge.
3. The timing experiment measures timing-offset sensitivity; it does not claim a Gardner or Mueller-Muller timing-recovery loop.
4. The pilot receiver assumes known pilot locations and symbols.
5. `experiment13_adaptive_modulation.m` is an actual adaptive-modulation extension. The Monte Carlo stopping rule used elsewhere is called adaptive sampling, not adaptive modulation.

## Main files

- `run_quick.m` – short validation run
- `run_full.m` – report-quality run
- `runAllExperiments.m` – experiment orchestrator
- `config/defaultConfig.m` – all simulation settings
- `src/+psk/` – reusable algorithms
- `experiments/` – report experiments
- `simulink/` – model builder and demo
- `tests/` – validation tests
- `report/` – recommended report structure and figure selection
