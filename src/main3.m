import image_funcs.*
import channel_funcs.*
import modulation_funcs.*
import plot_funcs.*
import matched_filter_funcs.*
import question_funcs.*
import equalizer_funcs.*


Fs = 32;
N = 1024;
T = 1;
f = (-N/2:N/2-1) * (Fs/N);

alpha = 0.5;
K = 6;

[t1, x1, X1, t2, x2, X2] = calc_q1(Fs, T, N, K, alpha);
% plot_q1(f, t1, x1, X1, t2, x2, X2);

% Question 8

[hs, srrc, hhs, hsrrc] = calc_q8(x1, x2, N);
% plot_q8(t1, t2, f, hs, srrc, hhs, hsrrc);

% Question 9

h = [1, 1/2, 3/4, -2/7];
bits = bitgen(1000, 42);
[time_vec1, bits_hs] = mod_hs(x1, bits, 2);
[time_vec2, bits_srrc] = mod_srrc(x2, bits, 2);
[h_channel, H, h_freq] = channel(h, 32);

% eyediagram(bits_hs, 32, 1, 16);
% eyediagram(bits_srrc, 32, 1);

% Pass the modulated signals through the channel
received_signal1 = conv(bits_hs, h_channel, 'same');
received_signal2 = conv(bits_srrc, h_channel, 'same');

channel_noise_hs = gen_noise(bits_hs, 0);
channel_noise_srrc = gen_noise(bits_srrc, 0);

received_signal1 = received_signal1 + channel_noise_hs;
received_signal2 = received_signal2 + channel_noise_srrc;

% eyediagram(received_signal1, 32, 1, 16);
% eyediagram(received_signal2, 32);

filtered_sig1 = conv(received_signal1, hs, 'same');
filtered_sig2 = conv(received_signal2, srrc, 'same');

% eyediagram(filtered_sig1, 64, 2);
% title("Eyediagram After Half-Sine Matched Filtering (2 Bit Duration)")
% eyediagram(filtered_sig2, 64, 2);
% title("Eyediagram After SRRC Matched Filtering (2 Bit Duration)")

% Create the impulse and frequency response for the zero-forcing equalizer.
[zf_h, zf_t, zf_H, zf_f] = ZF_equalizer(h_channel, 2^16, Fs);

% plot_freq(zf_f, zf_H, 'Zero-Forcing Equalizer');
% plot_time(zf_t, zf_h, 'Impulse Response of Zero-Forcing Equalizer', 'Amplitude');

zf_h = zf_h(1:10000);
zf_filteredsig1 = conv(zf_h, filtered_sig1, 'same');
zf_filteredsig2 = conv(zf_h, filtered_sig2, 'same');


eyediagram(zf_filteredsig1, 32, 1, 15);
title('Eyediagram of Half-Sine After ZF-Equalizer');
eyediagram(zf_filteredsig2, 32, 1, 31);
title('Eyediagram of SRRC After ZF-Equalizer');

% [mmse_h, t, mmse_H, mmse_f] = MMSE_equalizer(h_channel, 0, 2^16, Fs);
% % plot_freq(mmse_f, mmse_H, 'MMSE Equalizer')
% % plot_time(t, mmse_h, 'Impulse Response of MMSE Equalizer', 'Amplitude');
% 
% mmse1 = apply_MMSE(h_channel, 0, Fs, filtered_sig1);
% mmse2 = apply_MMSE(h_channel, 0, Fs, filtered_sig2);
% 
% mmse1 = mmse1(16000:end-100);
% mmse2 = mmse2(16000:end-100);
% 
% % eyediagram(mmse1, 32, 1, 16);
% % title('Eyediagram of Half-Sine After MMSE Equalizer')
% % eyediagram(mmse2, 32, 1);
% % title('Eyediagram of SRRC After MMSE Equalizer')


