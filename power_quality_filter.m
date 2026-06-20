% --- Step 1: Parameters & Signal Generation ---
Fs = 10000;                 % Sampling frequency (10 kHz)
t = 0:1/Fs:0.2;             % Time vector for 200 ms (10 cycles of 50 Hz)
f_fundamental = 50;         % Grid frequency (50 Hz)

% 1. Clean Fundamental Signal
V_fundamental = 230 * sqrt(2) * sin(2 * pi * f_fundamental * t);

% 2. Inject Harmonics (3rd, 5th, and 7th)
V_3rd = 40 * sin(2 * pi * (3 * f_fundamental) * t); % 150 Hz
V_5th = 30 * sin(2 * pi * (5 * f_fundamental) * t); % 250 Hz
V_7th = 150 * sin(2 * pi * (7 * f_fundamental) * t); % 350 Hz (High noise)

% 3. Total Distorted Grid Signal
V_distorted = V_fundamental + V_3rd + V_5th + V_7th;
% --- Step 2: Spectrum Analysis ---
N = length(V_distorted);
f = (0:N-1)*(Fs/N); % Frequency vector
V_fft = abs(fft(V_distorted))/N;

% Calculate Initial THD
thd_before = thd(V_distorted, Fs);
fprintf('Total Harmonic Distortion BEFORE filtering: %.2f%%\n', thd_before * 100);
% --- Step 3: Filter Design ---
Wp = 65 / (Fs/2);  % Passband edge frequency (normalized to Nyquist)
Ws = 120 / (Fs/2); % Stopband edge frequency (normalized to Nyquist)
Rp = 1;            % Passband ripple in dB
Rs = 40;           % Stopband attenuation in dB (drop noise by 40dB)

% Find the minimum filter order required
[n_order, Wn] = buttord(Wp, Ws, Rp, Rs);

% Generate Filter Coefficients (Numerator 'b', Denominator 'a')
[b, a] = butter(n_order, Wn, 'low');
% --- Step 4: Filtering & Post-Analysis ---
V_filtered = filter(b, a, V_distorted);

% Calculate Final THD
thd_after = thd(V_filtered, Fs);
fprintf('Total Harmonic Distortion AFTER filtering: %.2f%%\n', thd_after * 100);
% --- Step 5: Plotting ---
figure;

% Time Domain Plot
subplot(2,1,1);
plot(t*1000, V_distorted, 'r', 'LineWidth', 1); hold on;
plot(t*1000, V_filtered, 'b', 'LineWidth', 2);
title('Power Line Voltage Waveform Improvement');
xlabel('Time (ms)'); ylabel('Voltage (V)');
legend('Distorted Grid Signal', 'Clean Filtered Output');
grid on;

% Frequency Domain Plot
subplot(2,1,2);
plot(f(f<=500), V_fft(f<=500)*2, 'r', 'LineWidth', 1.5); hold on;
V_filtered_fft = abs(fft(V_filtered))/N;
plot(f(f<=500), V_filtered_fft(f<=500)*2, 'b', 'LineWidth', 1.5);
title('Frequency Spectrum Analysis');
xlabel('Frequency (Hz)'); ylabel('Magnitude');
legend('Before Filtering (Harmonics Present)', 'After Filtering');
grid on;