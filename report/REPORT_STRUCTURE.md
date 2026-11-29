# Recommended 15–25 page report structure

## 1. Introduction

- Digital bandpass modulation
- PSK operating principle
- BPSK, QPSK, 8-PSK, and 16-PSK
- Motivation: power efficiency versus spectral efficiency
- Objectives and scope

## 2. Mathematical modelling

- General M-PSK waveform
- I/Q and complex-envelope representation
- Gray labelling
- Signal-space coordinates
- Symbol and bit energy
- Minimum Euclidean distance
- AWGN model and Eb/N0 scaling
- Coherent detector and decision regions
- BER/SER expressions

## 3. Simulation methodology

- MATLAB project architecture
- Random bit generation and mapping
- Channel models
- Monte Carlo stopping rule and confidence intervals
- RRC pulse shaping and matched filtering
- Practical impairment experiments
- Assumptions: perfect synchronization in baseline, perfect CSI in equalized Rayleigh, known pilots in CFO experiment

## 4. Results and observations

Use a focused set of figures:

1. M-PSK constellations
2. AWGN BER: theory versus simulation
3. AWGN SER: theory versus simulation
4. Minimum distance and spectral efficiency
5. RRC eye diagram and spectrum
6. Normalized phase-offset sensitivity
7. AWGN versus Rayleigh fading
8. CFO before/after pilot correction
9. Fixed-bit-rate PSD comparison
10. Design trade-off and adaptive modulation

## 5. Discussion

- Why BPSK and Gray QPSK have identical ideal BER at equal Eb/N0
- Why higher M requires more SNR
- Gray versus binary mapping
- Effect of fading and equalization
- Sensitivity of high-order PSK to phase, CFO, and timing errors
- Bandwidth implications under fixed bit rate and fixed symbol rate
- Benefits and limitations of adaptive M-PSK

## 6. Conclusions

State quantitative findings and the recommended operating regions for each M.

## 7. References

Include lecture notes, a standard digital communications textbook, and MATLAB documentation used for implementation details.
