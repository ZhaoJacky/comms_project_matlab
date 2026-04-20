%{
Name: MMSE_equalizer
Purpose: Calculates the frequency and impulse response of a MMSE equalizer
using the channel's impulse response and noise power.
Inputs:
 * channel_imp: Impulse response of the channel.
 * noise_power: The noise power of the channel.
 * N: Number of taps.
 * fs: Sampling frequency.
Outputs:
 * mmse_h: Impulse response of the MMSE equalizer.
 * t: Time vector of the impulse response.
 * mmse_H: Frequency response of the MMSE equalizer.
 * f: Frequency vector of the frequency response.

%}
function [mmse_h, t, mmse_H, f] = MMSE_equalizer(channel_imp, noise_power, N, fs)
    [H, f] = freqz(channel_imp, 1, N*2, fs, 'whole');
    mmse_H = conj(H) ./ (abs(H).^2 + noise_power);
    mmse_h = ifft(mmse_H);
    t = (0:length(mmse_h)-1) / fs;
end