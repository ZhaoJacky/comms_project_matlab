%{
Name: ZF_equalizer
Purpose: Takes the impulse response for a channel and calculates the
frequency response and impulse response of its respective Zero-Forcing 
Equalizer.
Inputs:
 * channel_imp: Impulse response of the channel.
 * N: Number of taps.
 * fs: Sampling Frequency
Outputs:
 * zf_h: Impulse response of the Zero-Forcing Equalizer
 * zf_H: Frequency response of the Zero-Forcing Equalizer
 * f: Frequency axis of the frequency response.
 * t: Time axis for the impulse response.
%}
function [zf_h, t, zf_H, f] = ZF_equalizer(channel_imp, N, fs)
    [zf_H, f] = freqz(1, channel_imp, N*2, fs, 'whole');
    zf_h = ifft(zf_H);
    t = (0:length(zf_h)-1) / fs;
end