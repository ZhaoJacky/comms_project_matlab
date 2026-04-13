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

[G1, G2] = calc_q3(N, g1, g2);
plot_q3(f, G1, G2);

% Question 4

% Plots the eydiagram for the half-sine modulated signal.
eyediagram(hs_bits, Fs, T, Fs/2);
% Plots the eye diagram for the SRRC modulated signal.
eyediagram(srrc_bits, Fs, T);

% Question 5
h_upsampled = channel(Fs, true);
%}