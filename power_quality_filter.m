Fs = 10000;                 
t = 0:1/Fs:0.2;             
f_fundamental = 50;         

V_fundamental = 230 * sqrt(2) * sin(2 * pi * f_fundamental * t);

% Inject Odd Harmonics (3rd, 5th, and 7th)
V_3rd = 40 * sin(2 * pi * (3 * f_fundamental) * t); 
V_5th = 30 * sin(2 * pi * (5 * f_fundamental) * t); 
V_7th = 150 * sin(2 * pi * (7 * f_fundamental) * t); 

V_distorted = V_fundamental + V_3rd + V_5th + V_7th;
%  Spectrum Analysis 
N = length(V_distorted);
f = (0:N-1)*(Fs/N); 
V_fft = abs(fft(V_distorted))/N;

thd_before = thd(V_distorted, Fs);
fprintf('Total Harmonic Distortion BEFORE filtering: %.2f%%\n', thd_before * 100);
% Filter Design
Wp = 65 / (Fs/2);  
Ws = 120 / (Fs/2); 
Rp = 1;            
Rs = 40;           

[n_order, Wn] = buttord(Wp, Ws, Rp, Rs);

% Filter Coefficients (Numerator 'b', Denominator 'a')
[b, a] = butter(n_order, Wn, 'low');
% Filtering & Post-Analysis 
V_filtered = filter(b, a, V_distorted);

thd_after = thd(V_filtered, Fs);
fprintf('Total Harmonic Distortion AFTER filtering: %.2f%%\n', thd_after * 100);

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
