%{
Name: calc_q5
Purpose: Performs calculations for question 5.
Inputs:
 * samp_rate: sampling rate [spb]
Outputs:
 * H: upsampled channel frequency response [V]
 * f: frequency response [Hz]
%}
function [h, H, f] = calc_q5(samp_rate)
    import channel_funcs.*
    [h, H, f] = channel(samp_rate);
end