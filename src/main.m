import image_funcs.*
import channel_funcs.*
import modulation_funcs.*

% hello world

% Question 1

Fs = 32;
K = 6;
alpha = 0.5;
N = 1024;
T = 1;

% Generate the half-sine pulse.
[t1, x1, X1] = calc_g1(Fs, T, N);

% Plot the half-sine pulse.
figure;
plot(t1, x1);
xlabel('Time (s)');
ylabel('Amplitude');
title('Half-Sine Function');
grid on;

% Plot the frequency response of the half-sine pulse.
f = (-N/2:N/2-1) * (Fs/N);
X1 = fftshift(X1);
% Plot the magnitude and phase response
figure;
plot(f, 20*log10(abs(X1)));
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
title('Magnitude Response of Half-Sine Pulse');
grid on;

figure;
plot(f, angle(X1));
xlabel('Frequency (Hz)');
ylabel('Phase (radians)');
title('Phase Response of Half-Sine Pulse');
grid on;

% Generate the SRRC pulse.
[t2, x2, X2] = calc_g2(Fs, T, N, K, alpha);

% Plot the SRRC pulse.
figure;
plot(t2, x2)
xlabel('Time (s)');
ylabel('Amplitude');
title('SRRC Pulse');
grid on;

% Plot the frequency response of the SRRC pulse.
X2 = fftshift(X2);
% Plot the magnitude and phase response of the SRRC pulse
figure;
plot(f, 20*log10(abs(X2)));
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
title('Magnitude Response of SRRC Pulse');
grid on;

figure;
plot(f, angle(X2));
xlabel('Frequency (Hz)');
ylabel('Phase (radians)');
title('Phase Response of SRRC Pulse');
grid on;

% Question 2
