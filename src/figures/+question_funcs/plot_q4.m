%{
Name: plot_q4
Purpose: Creates plots for question 4.
Inputs:
 * Fs: sampling rate [Hz]
 * T: bit duration [s]
 * g1: half-sine pulse modulated bits
 * g2: SRRC pulse modulated bits
%}
function [ ] = plot_q4(Fs, T, g1, g2)
    eyediagram(g1, Fs, T, Fs/2);
    title("Half-sine pulse modulated bits");

    eyediagram(g2, Fs, T);
    title("SRRC pulse modulated bits");
end