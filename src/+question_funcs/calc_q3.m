%{
Name: calc_q3
Purpose: Performs calculations for question 3.
Inputs:
 * N: fft length [samples]
 * g1: modulated bits for half-sine pulse [V]
 * g2: modulated bits for SRRC pulse [V]
Outputs:
 * G1: frequency response for half-sine pulse modulated bits
 * G2: frequency response for half-sine pulse modulated bits
%}
function [G1, G2] = calc_q3(N, g1, g2)
    import modulation_funcs.*

    G1 = fftshift(fft(g1, N));
    G2 = fftshift(fft(g2, N));
end