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
% rng(42); % just so results are the same
num_bits = 10;
bits = bitgen(num_bits, 42);
% Questions
[t1, x1, X1, t2, x2, X2] = calc_q1(Fs, T, N, K, alpha);
plot_q1(f, t1, x1, X1, t2, x2, X2);
[t1, g1, t2, g2] = calc_q2(T, bits, x1, x2);
plot_q2(t1, g1, t2, g2, bits);
% Expanded SRRC plot with bit boundaries — full conv to show filter delay
symbols = 2 * bits - 1;
impulse_train = zeros(1, length(bits) * 32);
impulse_train(1:32:end) = symbols;
g2_full = conv(impulse_train, x2);   % full convolution, no trimming
% Time vector: the SRRC pulse spans -K*T to +K*T centered at 0, so the first
% output sample of the full conv corresponds to t = -K*T (the leading tail).
Fs_local = 32;   % samples per bit duration
t2_full = ((0:length(g2_full)-1) / Fs_local) - K*T;
figure;
plot(t2_full, g2_full);
title(sprintf('SRRC Modulated Bits: [%s]', num2str(bits)));
xlabel('Normalized Time (t/T)');
ylabel('Amplitude');
hold on;
% Bit boundaries only inside the actual bit window [0, num_bits]
for i = 0:num_bits
    xline(i, '--r');
end
% Bit labels centered in each bit duration
for i = 1:num_bits
    text(i-0.5, max(g2_full)*.95, num2str(bits(i)), ...
'HorizontalAlignment', 'center');
end
% Optional: shade or annotate the transient regions
xline(0, '-k', 'LineWidth', 1.2);                  % start of bit window
xline(num_bits, '-k', 'LineWidth', 1.2);           % end of bit window
hold off;
num_bits = 10000;
bits = bitgen(num_bits, 42);
[t1, g1, t2, g2] = calc_q2(T, bits, x1, x2);
N_q3 = length(g2);
f_q3 = (-N_q3/2:N_q3/2-1) * (Fs/N_q3);
[G1, G2] = calc_q3(N, g1, g2);
plot_q3(f, G1, G2);
%plot_q4(Fs, T, g1, g2);
h = [1, 1/2, 3/4, -2/7];
[h, H, f] = calc_q5(h, Fs * T);
plot_q5(H, f);
[h1, h2] = calc_q6(h, g1, g2);
plot_q6(Fs, T, h1, h2);