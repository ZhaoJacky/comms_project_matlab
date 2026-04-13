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
function [t2, x2, X2] = calc_g2(Fs, T, N, K, alpha)
    t2 = linspace(-K*T, K*T, 2*K*Fs+1);
    t2 = t2(1:end-1);

    x2 = rcosdesign(alpha, 2*K, Fs*T);
    x2 = x2(1:end-1);
    x2 = x2 / norm(x2);
    X2 = fftshift(fft(x2, N));
end