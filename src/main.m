import image_funcs.*
import channel_funcs.*
import modulation_funcs.*
import plot_funcs.*

% Question 1
Fs = 32;
K = 6;
alpha = 0.5;
N = 1024;
T = 1;
f = (-N/2:N/2-1) * (Fs/N);

% Generate the half-sine pulse.
[t1, x1, X1] = calc_g1(Fs, T, N);
X1 = fftshift(X1);

% Plot the impulse and frequency response of the half-sine pulse.
plot_single(t1, x1, 'Half-Sine Function', 'Time (s)', 'Amplitude');
plot_single(f, 20*log10(abs(X1)), 'Magnitude Response of Half-Sine Pulse', 'Frequency (Hz)', 'Magnitude (dB)');
plot_single(f, angle(X1), 'Phase Response of Half-Sine Pulse', 'Frequency (Hz)', 'Phase (radians)');

% Generate the SRRC pulse.
[t2, x2, X2] = calc_g2(Fs, T, N, K, alpha);
X2 = fftshift(X2);

% Plot the impulse and frequency response of the SRRC pulse.
plot_single(t2, x2, 'SRRC Function', 'Time (s)', 'Amplitude');
plot_single(f, 20*log10(abs(X2)), 'Magnitude Response of SRRC Pulse', 'Frequency (Hz)', 'Magnitude (dB)');
plot_single(f, angle(X2), 'Phase Response of SRRC Pulse', 'Frequency (Hz)', 'Phase (radians)');

% Question 2
