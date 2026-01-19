# EE3008 Linear Systems and Signal Processing Assignments

This repository contains MATLAB assignment codes and results for the **EE3008** course at **The Hong Kong Polytechnic University**. The projects focus on visualizing the fundamental principles of linear systems and signal processing through the manipulation of music waveforms.

## 📂 Assignments

### [HW1] Time-Domain Signal Manipulation

This assignment explores signal transformations in the time domain. The objective is to determine how the operations , , and  affect a piece of music.

* **Audio Loading & Extraction**: Utilized `audioread()` to load music waveforms and extracted a 10-second clip for analysis.

* **Time Expansion (Slow Motion)**: Simulated  by inserting zeros between every two sampled data points to halve the playback speed, exporting the result as `slow.mp4`.

* **Time Compression (Fast Forward)**: Simulated  by discarding every other sample to double the playback speed, exporting the result as `fast.mp4`.

* **Time Reversal (Backwards)**: Generated a backward version of the music () by reversing the sample array, exporting the result as `backwards.mp4`.

### [HW2] Frequency-Domain Filter Design

This assignment focuses on developing different filters (Low-Pass and High-Pass) in the frequency domain to modify audio signals.

* **FFT & IFFT Implementation**: Applied Fourier Transforms using custom functions `fft_PolyU()` and `ifft_PolyU()` to obtain frequency and spectrum vectors.

* **Ideal Filter Construction**: Designed ideal rectangular filter matrices containing '0's and '1's to perform elementwise multiplication with the signal spectrum.

* **Filter Application**:
**Low-Pass Filter (LPF)**: Implemented LPFs with cut-off frequencies of **1kHz** and **500Hz**.
**High-Pass Filter (HPF)**: Implemented an HPF with a **1kHz** cut-off frequency.

* **Result Export**: Generated and exported the filtered audio files as `lowpass.mp4` and `highpass.mp4`.
