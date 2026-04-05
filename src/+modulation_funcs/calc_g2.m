%{
Name: calc_g2
Purpose: Calculates the impulse and frequency response for an SRRC 
pulse-shaping function.
Inputs:
 * Fs: sampling rate [samples / second]
 * T: bit duration [seconds]
 * n: FFT length [samples]
 * K: truncation length
 * alpha: roll-off factor
Outputs:
 * t2: time array [seconds]
 * x2: impulse response [volts]
 * X2: frequency response [decibels]
%}
function [t2, x2, X2] = calc_g2(Fs, T, n, K, alpha)
    x2 = rcosdesign(alpha, 2*K, Fs*T, 'sqrt');
    x2 = x2 / norm(x2);
    X2 = fft(x2, n);
    t2 = (0:length(x2)-1) / Fs;

end