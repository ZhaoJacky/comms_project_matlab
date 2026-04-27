%{
Name: plot_q1
Purpose: Creates plots for question 1.
Inputs:
 * f: frequency array [Hz]
 * G1: shifted frequency response for half-sine pulse modulated bits [V]
 * G2: shifted frequency response for SRRC pulse modulated bits [V]
%}
function [ ] = plot_q3(f, G1, G2)
    import plot_funcs.*

    plot_freq(f, G1, "half-sine modulated bits");
    plot_freq(f, G2, "SRRC modulated bits");
end