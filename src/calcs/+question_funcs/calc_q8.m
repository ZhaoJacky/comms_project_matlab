%{
Name: calc_q8
Purpose: Calculates and returns the matched filter impulse responses
of the half-sine pulse and SRRC pulse. Also returns the frequency
response of those matched filter impulse responses.
Inputs:
 * x1: Impulse response of half-sine pulse
 * x2: Impulse response of SRRC pulse.
 * N: Number of FFT bins.
Outputs:
 * match_hs: Impulse response of half-sine matched filter
 * match_srrc: Impulse response of SRRC matched filter.
 * H_hs: Frequency response of half-sine matched filter.
 * H_srrc: Frequency response of SRRC matched filter.
%}
function [match_hs, match_srrc, H_hs, H_srrc] = calc_q8(x1, x2, N)
    import matched_filter_funcs.*

    match_hs = match(x1);
    match_srrc = match(x2);

    H_hs = fftshift(fft(match_hs, N));
    H_srrc = fftshift(fft(match_srrc, N));

end