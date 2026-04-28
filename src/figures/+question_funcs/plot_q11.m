%{
Name: plot_q11
Purpose: Creates plots for question 11.
Inputs:
 * Fs: sampling rate [Hz]
 * T: bit duration [s]
 * h1: zero-forcing equalizer output for half-sine pulse modulated bits
 * h1: zero-forcing equalizer output for SRRC pulse modulated bits
%}
function [ ] = plot_q11(Fs, T, h1, h2)
    eyediagram(h1, Fs, T);
    title("Zero-forcing equalizer output for half-sine function");

    eyediagram(h2, Fs, T);
    title("Zero-forcing equalizer output for SRRC function");
end