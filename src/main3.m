import image_funcs.*
import channel_funcs.*
import modulation_funcs.*
import plot_funcs.*
import matched_filter_funcs.*
import question_funcs.*
import equalizer_funcs.*
import detection_funcs.*
close all;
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
[time_vec1, bits_hs]   = mod_hs(x1, bits, 2);
[time_vec2, bits_srrc] = mod_srrc(x2, bits, 2);
[h_channel, H, h_freq] = channel(h, 32);
% Pass the modulated signals through the channel
% changed to full so the output isn't auto truncated
received_signal1 = conv(bits_hs, h_channel, 'full');
received_signal2 = conv(bits_srrc, h_channel, 'full');
% Noise disabled for alignment testing
% channel_noise_hs   = gen_noise(bits_hs,   0);
% channel_noise_srrc = gen_noise(bits_srrc, 0);
% received_signal1 = received_signal1 + channel_noise_hs;
% received_signal2 = received_signal2 + channel_noise_srrc;
% changed full (matched filter)
filtered_sig1 = conv(received_signal1, hs,   'full');
filtered_sig2 = conv(received_signal2, srrc, 'full');
% Create the impulse and frequency response for the zero-forcing equalizer.
[zf_h, zf_t, zf_H, zf_f] = ZF_equalizer(h_channel, 2^16, Fs);
% plot_freq(zf_f, zf_H, 'Zero-Forcing Equalizer');
% plot_time(zf_t, zf_h, 'Impulse Response of Zero-Forcing Equalizer', 'Amplitude');
zf_h = zf_h(1:10000);
% changed to full ZF equalizer
zf_filteredsig1 = conv(zf_h, filtered_sig1, 'full');
zf_filteredsig2 = conv(zf_h, filtered_sig2, 'full');

zf_filteredsig1 = zf_filteredsig1(33:32032); % skip 1 bit delay (32), take 1000 bits
zf_filteredsig2 = zf_filteredsig2(193:32192); % skip 6 bit delay (6*32), take 1000 bits

eyediagram(zf_filteredsig1, 32, 1);
title('Eyediagram of Half-Sine After ZF-Equalizer');
eyediagram(zf_filteredsig2, 32, 1);
title('Eyediagram of SRRC After ZF-Equalizer');

[mmse_h, t, mmse_H, mmse_f] = MMSE_equalizer(h_channel, 0, 2^16, Fs);
plot_freq(mmse_f, mmse_H, 'MMSE Equalizer')
plot_time(t, mmse_h, 'Impulse Response of MMSE Equalizer', 'Amplitude');

mmse1 = apply_MMSE(h_channel, 0, Fs, filtered_sig1);
mmse2 = apply_MMSE(h_channel, 0, Fs, filtered_sig2);

%mmse1 = mmse1(16000:end-100);
%mmse2 = mmse2(16000:end-100);
mmse1 = mmse1(33:32032); % same as zf
mmse2 = mmse2(193:32192);
eyediagram(mmse1, 32, 1);
title('Eyediagram of Half-Sine After MMSE Equalizer')
eyediagram(mmse2, 32, 1);
title('Eyediagram of SRRC After MMSE Equalizer')

% fprintf('First 10 bits\n');
[sampled_output1, sampled_output2] = sampler(mmse1, mmse2, T, Fs);
[detected_bits1, detected_bits2, bit_matrix1, bit_matrix2] = detector(sampled_output1, sampled_output2);
%bits_row = double(bits(:).');
% fprintf('Original: %s\n', num2str(bits_row(1:10)));
% fprintf('HS: %s\n', num2str(detected_bits1(2:11)));
% fprintf('SRRC: %s\n', num2str(detected_bits2(7:16)));
% fprintf('bits_hs length: %d\n', length(bits_hs));
% fprintf('bits_srrc length: %d\n', length(bits_srrc));
% fprintf('output 1: %d\n', length(zf_filteredsig1));
% fprintf('output 2: %d\n', length(zf_filteredsig2));

% [num_correct1, num_correct2] = compare_bits(bits, detected_bits1(2:1001), detected_bits2(7:1006));
% disp(num_correct1)
% disp(num_correct2)
%close all;