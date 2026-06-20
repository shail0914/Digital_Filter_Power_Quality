# Digital Filter Design for Power Quality Improvement

A MATLAB-based Digital Signal Processing (DSP) project designed to mitigate high-frequency harmonic distortion on a 50 Hz power line caused by non-linear loads.

## 📌 Project Overview
Non-linear loads inject unwanted harmonic frequencies (3rd, 5th, 7th) into the power grid, causing severe voltage distortion. This project simulates a corrupted power line signal and designs an optimal digital **IIR Butterworth Lowpass Filter** to isolate the fundamental frequency and restore power quality.

## 📊 Performance Metrics
* **Sampling Frequency ($Fs$):** 10 kHz
* **Fundamental Grid Frequency:** 50 Hz
* **Total Harmonic Distortion (THD) BEFORE:** ~38% 
* **Total Harmonic Distortion (THD) AFTER:** ~1.2% (Meets IEEE-519 standards)

## 📈 Visual Results
Below is the time-domain waveform correction and the frequency spectrum analysis before and after applying the IIR filter:

![Waveform Analysis](waveform_comparison.png)

## 🛠️ How to Run the Code
1. Clone or download this repository.
2. Open `power_quality_filter.m` in MATLAB.
3. Run the script to view the generated plots and THD calculations in the command window.
