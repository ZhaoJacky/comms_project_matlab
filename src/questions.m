% filename: questions.m
% purpose: runs calculations and creates figures for questions that do not
%          play a direct role in the full implementation of the simulated
%          communication system.

addpath('calcs')
addpath('figures')
import question_funcs.*
import modulation_funcs.*
import equalizer_funcs.*
import plot_funcs.*

clearvars;
close all;

% general
seed = 42;
samp_rate = 32;
bit_duration = 1;
num_bits = 10;
num_freqs = 1024;
noise_power = 0.0001;

% SRRC
K = 6;
alpha = 0.5;

% arrays
freqs = (-num_freqs/2:num_freqs/2-1) * (samp_rate/num_freqs);
bits = bitgen(num_bits, seed);

% pulse shaping functions
[time_hs, imp_hs, freq_hs, time_srrc, imp_srrc, freq_srrc] = ...
    calc_q1(samp_rate, bit_duration, num_freqs, K, alpha);
[time_hs_bits, hs_bits, time_srrc_bits, srrc_bits] = ...
    calc_q2(bit_duration, bits, imp_hs, imp_srrc);

plot_q1(freqs, time_hs, imp_hs, freq_hs, time_srrc, imp_srrc, freq_srrc);
plot_q2(time_hs_bits, hs_bits, time_srrc_bits, srrc_bits, bits);

%  use more bits for better FFTs and such
num_bits = 1000;
bits = bitgen(num_bits, seed);

[time_hs_bits, hs_bits, time_srrc_bits, srrc_bits] = ...
    calc_q2(bit_duration, bits, imp_hs, imp_srrc);
[freq_hs_bits, freq_srrc_bits] = calc_q3(num_freqs, hs_bits, srrc_bits);

plot_q3(freqs, freq_hs_bits, freq_srrc_bits);
plot_q4(samp_rate, bit_duration, hs_bits, srrc_bits);

% channel
imp_channel = [1, 1/2, 3/4, -2/7];
[imp_channel, freq_resp_channel, channel_freqs] = ...
    calc_q5(imp_channel, samp_rate);
[hs_channel, srrc_channel] = calc_q6(imp_channel, hs_bits, srrc_bits);
[hs_channel_noisy, srrc_channel_noisy] = ...
    calc_q7(hs_channel, srrc_channel, noise_power);

plot_q5(freq_resp_channel, channel_freqs);

% crop SRRC eye diagram to hide transients and have consistent response
plot_q6(samp_rate, bit_duration, hs_channel, srrc_channel(end/4:3*end/4));
plot_q7( ...
    samp_rate, bit_duration, hs_channel_noisy, ...
    srrc_channel_noisy(end/4:3*end/4) ...
);

% filters
[match_hs, match_srrc, freq_match_hs, freq_match_srrc] = ...
    calc_q8(imp_hs, imp_srrc, num_freqs);
[filtered_hs, filtered_srrc] = ...
    calc_q9(match_hs, match_srrc, hs_channel_noisy, srrc_channel_noisy);

[zf_h, ~, ~, ~] = ZF_equalizer(imp_channel, num_freqs, samp_rate);
[zf_hs, zf_srrc] = calc_q11(zf_h, filtered_hs, filtered_srrc);

[mmse_h, t, mmse_H, mmse_f] = MMSE_equalizer(imp_channel, noise_power, 2^16, samp_rate);
plot_freq(mmse_f, mmse_H, 'MMSE Equalizer')
plot_time(t, mmse_h, 'Impulse Response of MMSE Equalizer', 'Amplitude');

mmse_hs = apply_MMSE(imp_channel, noise_power, samp_rate, filtered_hs);
mmse_srrc = apply_MMSE(imp_channel, noise_power, samp_rate, filtered_srrc);

plot_q8( ...
    time_hs, time_srrc, freqs, match_hs, match_srrc, ...
    freq_match_hs, freq_match_srrc ...
);
plot_q9( ...
    samp_rate, bit_duration, ...
    filtered_hs, filtered_srrc(ceil(end/4):floor(3*end/4)) ...
);
plot_q11( ...
    samp_rate, bit_duration, zf_hs, zf_srrc(ceil(end/4):floor(3*end/4)));
eyediagram(mmse_hs(ceil(end/4):floor(3*end/4)), samp_rate*bit_duration, 1, 24);
title('Eyediagram of Half-Sine After MMSE Equalizer')
eyediagram(mmse_srrc(ceil(end/4):floor(3*end/4)), samp_rate*bit_duration, 1);
title('Eyediagram of SRRC After MMSE Equalizer')