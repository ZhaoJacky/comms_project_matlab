import image_funcs.*
import channel_funcs.*
import modulation_funcs.*
import plot_funcs.*

% Question 1
Fs = 32;
N = 1024;
T = 1;
f = (-N/2:N/2-1) * (Fs/N);

K_list = 2:6; % parameter space
K_val = 6;    % default value
alpha_list = 0.25:0.25:0.75;
alpha_val = 0.5;

% Generate the half-sine pulse.
[t1, x1, X1] = calc_g1(Fs, T, N);
X1 = fftshift(X1);

% Plot the impulse and frequency response of the half-sine pulse.
plot_single(t1, x1, 'Half-Sine Function', 'Time (s)', 'Amplitude');
plot_single(f, 20*log10(abs(X1)), 'Magnitude Response of Half-Sine Pulse', 'Frequency (Hz)', 'Magnitude (dB)');
plot_single(f, angle(X1), 'Phase Response of Half-Sine Pulse', 'Frequency (Hz)', 'Phase (radians)');

% explore K parameter space
for K = K_list
    % Generate the SRRC pulse.
    [t2, x2, X2] = calc_g2(Fs, T, N, K, alpha_val);
    X2 = fftshift(X2);

    % Plot the impulse and frequency response of the SRRC pulse.
    plot_single(t2, x2, sprintf('SRRC Function (K=%d, alpha=%.2f)', K, alpha_val), 'Time (s)', 'Amplitude');
    plot_single(f, 20*log10(abs(X2)), sprintf('Magnitude Response of SRRC Pulse (K=%d, alpha=%.2f)', K, alpha_val), 'Frequency (Hz)', 'Magnitude (dB)');
    plot_single(f, angle(X2), sprintf('Phase Response of SRRC Pulse (K=%d, alpha=%.2f)', K, alpha_val), 'Frequency (Hz)', 'Phase (radians)');
end

% explore alpha parameter space
for alpha = alpha_list
    % Generate the SRRC pulse.
    [t2, x2, X2] = calc_g2(Fs, T, N, K_val, alpha);
    X2 = fftshift(X2);

    % Plot the impulse and frequency response of the SRRC pulse.
    plot_single(t2, x2, sprintf('SRRC Function (K=%d, alpha=%.2f)', K_val, alpha), 'Time (s)', 'Amplitude');
    plot_single(f, 20*log10(abs(X2)), sprintf('Magnitude Response of SRRC Pulse (K=%d, alpha=%.2f)', K_val, alpha), 'Frequency (Hz)', 'Magnitude (dB)');
    plot_single(f, angle(X2), sprintf('Phase Response of SRRC Pulse (K=%d, alpha=%.2f)', K_val, alpha), 'Frequency (Hz)', 'Phase (radians)');
end

% Question 2
