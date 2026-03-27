# Signal Noise Addition and Removal using MATLAB

## Objective

The objective of this experiment is to simulate the process of adding
and removing noise from a signal using MATLAB. It demonstrates how noise
affects a signal and how filtering techniques can be used to reduce
noise.

## Methodology

### 1. Signal Generation

A sinusoidal signal was generated with a sampling frequency of 1000 Hz,
signal frequency of 5 Hz, and amplitude of 1.

### 2. Noise Addition

Gaussian white noise was added to the original signal to simulate
real-world noise interference.

### 3. Visualization

Both the original and noisy signals were plotted to observe the effect
of noise.

### 4. Noise Removal

A moving average filter was applied to remove high-frequency noise from
the signal. This method was used as an alternative to the Butterworth
filter due to toolbox limitations.

## Observations

The noisy signal showed random fluctuations due to added noise. After
filtering, the signal became smoother and closer to the original signal.

## Experimentation

Different noise levels and window sizes were tested. Increasing the
window size resulted in smoother signals but reduced detail.

## Conclusion

The moving average filter effectively reduces noise while preserving the
general shape of the signal. This experiment highlights the importance
of filtering in signal processing.
