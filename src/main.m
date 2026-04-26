import question_funcs.*
import modulation_funcs.*

close all;

% Parameters
Fs = 32;
N = 1024;
T = 1;
f = (-N/2:N/2-1) * (Fs/N);

K = 6;
alpha = 0.5;

num_bits = 10;
bits = bitgen(num_bits, 42);

% Questions
[t1, x1, X1, t2, x2, X2] = calc_q1(Fs, T, N, K, alpha);
plot_q1(f, t1, x1, X1, t2, x2, X2);

[t1, g1, t2, g2] = calc_q2(T, bits, x1, x2);
plot_q2(t1, g1, t2, g2);

[G1, G2] = calc_q3(N, g1, g2);
plot_q3(f, G1, G2);

num_bits = 10000;
bits = bitgen(num_bits, 42);
[t1, g1, t2, g2] = calc_q2(T, bits, x1, x2);
%plot_q4(Fs, T, g1, g2);
h = [1, 1/2, 3/4, -2/7];

[h, H, f] = calc_q5(h, Fs * T);
%plot_q5(H, f);

[h1, h2] = calc_q6(h, g1, g2);
plot_q6(Fs, T, h1, h2);