import image_funcs.*
import channel_funcs.*
import modulation_funcs.*
import plot_funcs.*
import matched_filter_funcs.*
import question_funcs.*
import equalizer_funcs.*
import detection_funcs.*


Fs = 32;
N = 1024;
T = 1;
f = (-N/2:N/2-1) * (Fs/N);
alpha = 0.5;
K = 6;

[t1, x1, X1, t2, x2, X2] = calc_q1(Fs, T, N, K, alpha);

[hs, srrc, hhs, hsrrc] = calc_q8(x1, x2, N);

h = [1, 1/2, 3/4, -2/7];

[image, a, b, c, d] = preprocess('tufts.jpg');

image_array = convert(image);

[time_vec1, bits_hs]   = mod_hs(x1, image_array, 1);
[time_vec2, bits_srrc] = mod_srrc(x2, image_array, 1);

[h_channel, H, h_freq] = channel(h, 32);

received_signal1 = conv(bits_hs, h_channel, 'full');
received_signal2 = conv(bits_srrc, h_channel, 'full');

filtered_sig1 = conv(received_signal1, hs,   'full');
filtered_sig2 = conv(received_signal2, srrc, 'full');

[zf_h, zf_t, zf_H, zf_f] = ZF_equalizer(h_channel, 2^16, Fs);

zf_filteredsig1 = conv(zf_h, filtered_sig1, 'full');
zf_filteredsig2 = conv(zf_h, filtered_sig2, 'full');


