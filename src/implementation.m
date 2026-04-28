import image_funcs.*
import channel_funcs.*
import modulation_funcs.*
import plot_funcs.*
import matched_filter_funcs.*
import equalizer_funcs.*
import detection_funcs.*
addpath('calcs')
addpath('figures')
import question_funcs.*

Fs = 32;
N = 1024;
T = 1;
f = (-N/2:N/2-1) * (Fs/N);
alpha = 0.5;
K = 6;

[t1, x1, X1, t2, x2, X2] = calc_q1(Fs, T, N, K, alpha);

[hs, srrc, hhs, hsrrc] = calc_q8(x1, x2, N);

h = [1, 1/2, 3/4, -2/7];
h1 = [0.5, 1, 0, 0.63, 0, 0, 0, 0, 0.25, 0, 0, 0, 0.16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.1];
h2 = [1, 0.4365, 0.1905, 0.0832, 0, 0.0158, 0, 0.003];

[image, a, b, c, d] = preprocess('squares.jpg'); % or tufts.jpg or squares.jpg

image_array = convert(image);
n_bits = length(image_array);

[time_vec1, bits_hs]   = mod_hs(x1, image_array, 1);
[time_vec2, bits_srrc] = mod_srrc(x2, image_array, 1);

[h_channel, H, h_freq] = channel(h1, 32); % or h and h2
% plot_freq(h_freq, H, 'Outdoor Channel'); % or Indoor Channe;

gain1 = sum(abs(h1).^2);
gain2 = sum(abs(h2).^2);

disp(gain1);
disp(gain2);

% sweep for q14

%noise_list = [0, 0.001, 0.01, 0.05, 0.1, 0.3];

% sweep for q15
noise_list = [0, 0.005, 0.01, 0.02, 0.03, 0.05, 0.08, 0.1];
figure_noise = [0, 0.01, 0.05, 0.1];

% for k = 1:length(noise_list)
%     noise = noise_list(k);
% 
%     received_signal1 = conv(bits_hs, h_channel, 'full');
%     received_signal2 = conv(bits_srrc, h_channel, 'full');
%     received_signal1 = received_signal1 + gen_noise(received_signal1, noise);
%     received_signal2 = received_signal2 + gen_noise(received_signal2, noise);
% 
%     filtered_sig1 = conv(received_signal1, hs, 'full');
%     filtered_sig2 = conv(received_signal2, srrc, 'full');
% 
%     [zf_h, zf_t, zf_H, zf_f] = ZF_equalizer(h_channel, 2^16, Fs);
%     zf_filteredsig1 = conv(zf_h, filtered_sig1, 'full');
%     zf_filteredsig2 = conv(zf_h, filtered_sig2, 'full');
%     zf_filteredsig1 = zf_filteredsig1(33 : 32 + n_bits*32);
%     zf_filteredsig2 = zf_filteredsig2(193 : 192 + n_bits*32);
%     [sampled_output1, sampled_output2] = sampler(zf_filteredsig1, zf_filteredsig2, T, Fs);
%     [detected_bits1, detected_bits2, bm_zf1, bm_zf2] = detector(sampled_output1, sampled_output2);
%     % [sampled_output1, sampled_output2] = sampler(zf_filteredsig1, zf_filteredsig2, T, Fs);
%     % [detected_bits1, detected_bits2] = detector(sampled_output1, sampled_output2);
% 
%     % mmse
%     mmse1 = apply_MMSE(h_channel, noise, Fs, filtered_sig1);
%     mmse2 = apply_MMSE(h_channel, noise, Fs, filtered_sig2);
%     mmse1 = mmse1(33 : 32 + n_bits*32);
%     mmse2 = mmse2(193 : 192 + n_bits*32);
%     [sampled_mmse1, sampled_mmse2] = sampler(mmse1, mmse2, T, Fs);
%     [detected_mmse1, detected_mmse2, bitmatrix1, bitmatrix2] = detector(sampled_mmse1, sampled_mmse2);
%     %[num_correct1, num_correct2] = compare_bits(image_array, detected_mmse1, detected_mmse2);
% 
%     %q15 error counting
%     img_row = double(image_array(:).');
%     e_zf_hs   = sum(img_row ~= double(detected_bits1(1:n_bits)));
%     e_zf_srrc = sum(img_row ~= double(detected_bits2(1:n_bits)));
%     e_mmse_hs = sum(img_row ~= double(detected_mmse1(1:n_bits)));
%     e_mmse_srrc = sum(img_row ~= double(detected_mmse2(1:n_bits)));
%     if noise > 0, SNR_dB = 10*log10(1/noise); 
%     else, SNR_dB = Inf; 
%     end
%     fprintf('sigma^2=%g  SNR=%.2f dB  | ZF: HS=%d SRRC=%d  | MMSE: HS=%d SRRC=%d\n', noise, SNR_dB, e_zf_hs, e_zf_srrc, e_mmse_hs, e_mmse_srrc);
%     % q14 and 16 image figures only at selected noise levels
%     if ismember(noise, figure_noise)
%         img_zf_hs    = postprocess(reverse_convert(bm_zf1,    c, d), a, b);
%         img_zf_srrc  = postprocess(reverse_convert(bm_zf2,    c, d), a, b);
%         img_mmse_hs   = postprocess(reverse_convert(bitmatrix1, c, d), a, b);
%         img_mmse_srrc = postprocess(reverse_convert(bitmatrix2, c, d), a, b);
% 
%         figure('Name', sprintf('ZF Half-Sine, sigma^2 = %g', noise), 'NumberTitle', 'off');
%         imshow(img_zf_hs); drawnow;
%         title(sprintf('ZF Half-Sine, noise = %g, SNR = %.1f dB', noise, SNR_dB));
% 
%         figure('Name', sprintf('ZF SRRC, sigma^2 = %g', noise), 'NumberTitle', 'off');
%         imshow(img_zf_srrc); drawnow;
%         title(sprintf('ZF SRRC, noise = %g, SNR = %.1f dB', noise, SNR_dB));
% 
%         figure('Name', sprintf('MMSE Half-Sine, sigma^2 = %g', noise), 'NumberTitle', 'off');
%         imshow(img_mmse_hs); drawnow;
%         title(sprintf('MMSE Half-Sine, noise = %g, SNR = %.1f dB', noise, SNR_dB));
% 
%         figure('Name', sprintf('MMSE SRRC, sigma^2 = %g', noise), 'NumberTitle', 'off');
%         imshow(img_mmse_srrc); drawnow;
%         title(sprintf('MMSE SRRC, noise = %g, SNR = %.1f dB', noise, SNR_dB));
%     end
%     % reconvert_img1 = reverse_convert(bitmatrix1, c, d);
%     % reconvert_img2 = reverse_convert(bitmatrix2, c, d);
%     % image_hs = postprocess(reconvert_img1, a, b);
%     % image_srrc = postprocess(reconvert_img2, a, b);
%     % figure('Name', sprintf('Half-Sine, sigma^2 = %g', noise), 'NumberTitle', 'off');
%     % imshow(image_hs); 
%     % drawnow;
%     % title(sprintf('Half-Sine, noise = %g', noise));
%     % figure('Name', sprintf('SRRC, sigma^2 = %g', noise), 'NumberTitle', 'off');
%     % imshow(image_srrc); 
%     % drawnow;
%     % title(sprintf('SRRC, noise = %g', noise));
% end

received_signal1 = conv(bits_hs, h_channel, 'full');
received_signal2 = conv(bits_srrc, h_channel, 'full');

noise = gen_noise(received_signal1, 0.1);
received_signal1 = received_signal1 + noise;
received_signal2 = received_signal2 + noise;

filtered_sig1 = conv(received_signal1, hs,   'full');
filtered_sig2 = conv(received_signal2, srrc, 'full');

[zf_h, zf_t, zf_H, zf_f] = ZF_equalizer(h_channel, 2^16, Fs);

zf_filteredsig1 = conv(zf_h, filtered_sig1, 'full');
zf_filteredsig2 = conv(zf_h, filtered_sig2, 'full');

zf_filteredsig1 = zf_filteredsig1(33 : 32 + n_bits*32);
zf_filteredsig2 = zf_filteredsig2(193 : 192 + n_bits*32);

[sampled_output1, sampled_output2] = sampler(zf_filteredsig1, zf_filteredsig2, T, Fs);
[detected_bits1, detected_bits2, bitmatrix1, bitmatrix2]   = detector(sampled_output1, sampled_output2);

% mmse 
mmse1 = apply_MMSE(h_channel, 0.1, Fs, filtered_sig1);
mmse2 = apply_MMSE(h_channel, 0.1, Fs, filtered_sig2);
mmse1 = mmse1(33 : 32 + n_bits*32);
mmse2 = mmse2(193 : 192 + n_bits*32);

[sampled_mmse1, sampled_mmse2] = sampler(mmse1, mmse2, T, Fs);
[detected_mmse1, detected_mmse2, bitmatrix3, bitmatrix4] = detector(sampled_mmse1, sampled_mmse2);

[num_correct1, num_correct2] = compare_bits(image_array, detected_mmse1, detected_mmse2);

% bitmatrix1 = half-sine ZF
% bitmatrix2 = SRRC ZF
% bitmatrix3 = half-sine MMSE
% bitmatrix4 = SRRC MMSE
reconvert_img = reverse_convert(bitmatrix4, c, d);
image = postprocess(reconvert_img, a, b);

imshow(image);