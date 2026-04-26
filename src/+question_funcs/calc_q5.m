%{
Name: calc_q5
Purpose: Performs calculations for question 5.
Inputs:
 * h: Original impulse response coefficients of the channel.
 * samp_rate: sampling rate [spb]
Outputs:
 * h: Upsampled impulse response.
 * H: upsampled channel frequency response [V]
 * f: frequency response [Hz]
%}
function [h, H, f] = calc_q5(h, samp_rate)
    import channel_funcs.*
    [h, H, f] = channel(h, samp_rate);
end