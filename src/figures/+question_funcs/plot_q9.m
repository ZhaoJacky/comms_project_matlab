%{
Name: plot_q9
Purpose: Creates plots for question 9.
Inputs:
 * Fs: sampling rate [Hz]
 * T: bit duration [s]
 * h1: matched filter output for half-sine pulse modulated bits
 * h1: matched filter output for SRRC pulse modulated bits
%}
function [ ] = plot_q9(Fs, T, h1, h2)
    eyediagram(h1, Fs, T);
    title("Matched filter output for half-sine function");

    eyediagram(h2, Fs, T);
    title("Matched filter output for SRRC function");
end