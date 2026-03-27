clc; clear; close all;

%% 1. Parameters
fs = 1000;              % Sampling frequency (Hz)
t = 0:1/fs:1;           % Time vector
f_signal = 5;           % Signal frequency (Hz)
amplitude = 1;          % Amplitude

%% 2. Generate Sinusoidal Signal
original_signal = amplitude * sin(2*pi*f_signal*t);

%% 3. Add Gaussian White Noise
noise_level = 0.5;      % Noise strength (adjustable)
noise = noise_level * randn(size(t));
noisy_signal = original_signal + noise;

%% 4. Plot Original and Noisy Signals
figure;
subplot(2,1,1);
plot(t, original_signal, 'b');
title('Original Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

subplot(2,1,2);
plot(t, noisy_signal, 'r');
title('Noisy Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

%% 5. Noise Removal using Moving Average Filter (NO TOOLBOX)
window_size = 20;   % Adjust this value (higher = smoother)
filtered_signal = movmean(noisy_signal, window_size);

%% 6. Plot Filtered Signal
figure;
plot(t, noisy_signal, 'r'); hold on;
plot(t, filtered_signal, 'g', 'LineWidth', 1.5);
legend('Noisy Signal', 'Filtered Signal');
title('Noise Removal using Moving Average Filter');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

%% 7. Compare Original and Filtered Signals
figure;
plot(t, original_signal, 'b'); hold on;
plot(t, filtered_signal, 'g', 'LineWidth', 1.5);
legend('Original Signal', 'Filtered Signal');
title('Original vs Filtered Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;