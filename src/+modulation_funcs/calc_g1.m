%{
Name: calc_g1
Purpose: Calculates the impulse and frequency response for a half-sine 
pulse shaping function.
Inputs:
 * Fs: sampling rate [Hz]
 * T: bit duration [s]
 * N: FFT length [samples]
Outputs:
 * t1: time array [s]
 * x1: impulse response [V]
 * X1: shifted frequency response [V]
%}
function [t1, x1, X1] = calc_g1(Fs, T, N)
    t1 = linspace(0, T, (Fs*T)+1);
    t1 = t1(1:end-1);

    x1 = sin(pi/T * t1);
    x1 = x1 / norm(x1);
    X1 = fftshift(fft(x1, N));
end