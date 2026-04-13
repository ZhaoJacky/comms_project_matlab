import question_funcs.*

close all;

% Parameters
Fs = 32;
N = 1024;
T = 1;
f = (-N/2:N/2-1) * (Fs/N);

K = 6;
alpha = 0.5;

num_bits = 10;

% Questions
[t1_1, x1, X1, t2_1, x2, X2] = calc_q1(Fs, T, N, K, alpha);
plot_q1(f, t1_1, x1, X1, t2_1, x2, X2);

[t1_2, g1, t2_2, g2] = calc_q2(T, num_bits, x1, x2);
plot_q2(t1_2, g1, t2_2, g2);

%{ 
Question 2

randbits = randi([0, 1], 1, 10);
[time_vec, hs_bits] = mod_hs(x1, randbits, 1);

% Plots the half-sine modulated bits.
figure;
plot(time_vec, hs_bits);
xlabel('Time (s)');
ylabel('Amplitude');
title('Half-Sine Modulated Bits');
grid on;

randbits_up = upsample(randbits, 32);
[time_vec, srrc_bits] = mod_srrc(x2, randbits, 1);
% Plots the SRRC modulated bits.
figure;
plot(time_vec, srrc_bits);
xlabel('Time (s)');
ylabel('Amplitude');
title('SRRC Modulated Bits');
grid on;


% Question 3

% Plots the frequency response of the half-sine modulated bits.
Hs_bits_freq = fftshift(fft(hs_bits, N));
figure;
plot(f, 20*log10(abs(Hs_bits_freq)));
xlabel('Frequency (Hz)')
ylabel('Magnitude (dB)')
title('Magnitude Response of Half-Sine Modulated Bit Stream')

figure;
plot(f, angle(Hs_bits_freq))
xlabel('Frequency (Hz)');
ylabel('Phase (radians)');
title('Phase Response of Half-Sine Modulated Bit Stream');
grid on;

% Plots the frequency response of the SRRC modulated bits.
srrc_bits_freq = fftshift(fft(srrc_bits, N));
figure;
plot(f, 20*log10(abs(srrc_bits_freq)));
xlabel('Frequency (Hz)')
ylabel('Magnitude (dB)')
title('Magnitude Response of SRRC Modulated Bit Stream')

figure;
plot(f, angle(srrc_bits_freq))
xlabel('Frequency (Hz)');
ylabel('Phase (radians)');
title('Phase Response of SRRC Modulated Bit Stream');
grid on;


% Question 4

% Plots the eydiagram for the half-sine modulated signal.
eyediagram(hs_bits, Fs, T, Fs/2);
% Plots the eye diagram for the SRRC modulated signal.
eyediagram(srrc_bits, Fs, T);

% Question 5
h_upsampled = channel(Fs, true);
%}