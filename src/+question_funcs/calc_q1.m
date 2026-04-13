
%{
Name: calc_q1
Purpose: Performs calculations for question 1.
Inputs:
 * Fs: sampling rate [Hz]
 * T: bit duration [s]
 * N: fft length [samples]
 * K: truncation length [s]
 * alpha: rolloff factor
Outputs:
 * t1: time array for half-sine pulse [s]
 * x1: impulse response for half-sine pulse [V]
 * X1: shifted frequency response for half-sine pulse [V]
 * t2: time array for SRRC pulse [s]
 * x2: impulse response for SRRC pulse [V]
 * X2: shifted frequency response for SRRC pulse [V]
%}
function [t1, x1, X1, t2, x2, X2] = calc_q1(Fs, T, N, K, alpha)
    import modulation_funcs.*

    [t1, x1, X1] = calc_g1(Fs, T, N);
    [t2, x2, X2] = calc_g2(Fs, T, N, K, alpha);
end