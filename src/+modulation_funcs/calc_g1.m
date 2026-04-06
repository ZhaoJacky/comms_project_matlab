%{
Name: calc_g1
Purpose: Calculates the impulse and frequency response for a half-sine 
pulse shaping function.
Inputs:
 * samp_rate: sampling rate [samples / bit]
 * T: bit duration [seconds]
 * n: FFT length [samples]
Outputs:
 * t1: time array [seconds]
 * x1: impulse response [volts]
 * X1: frequency response [decibels]
%}
function [t1, x1, X1] = calc_g1(samp_rate, T, n)
    t1 = linspace(0, T, samp_rate+1);
    t1 = t1(1:end-1);
    x1 = sin(pi/T * t1);
    x1 = x1 / norm(x1);
    X1 = fft(x1, n);
end