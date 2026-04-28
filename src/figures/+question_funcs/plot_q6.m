%{
Name: plot_q6
Purpose: Creates plots for question 6.
Inputs:
 * Fs: sampling rate [Hz]
 * T: bit duration [s]
 * h1: channel output for half-sine pulse modulated bits
 * h1: channel output for SRRC pulse modulated bits
%}
function [ ] = plot_q6(Fs, T, h1, h2)
    eyediagram(h1, Fs, T, Fs/2);
    title("Channel output for half-sine function")

    eyediagram(h2, Fs, T);
    title("Channel output for SRRC function")
end