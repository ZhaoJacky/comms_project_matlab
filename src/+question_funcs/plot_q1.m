%{
Name: plot_q1
Purpose: Creates plots for question 1.
Inputs:
 * f: frequency array [Hz]
 * t1: time array for half-sine pulse [s]
 * x1: impulse response for half-sine pulse [V]
 * X1: shifted frequency response for half-sine pulse [V]
 * t2: time array for SRRC pulse [s]
 * x2: impulse response for SRRC pulse [V]
 * X2: shifted frequency response for SRRC pulse [V]
%}
function [ ] = plot_q1(f, t1, x1, X1, t2, x2, X2)
    import plot_funcs.*

    title_fmt = "Impulse response of %s";

    title = "half-sine pulse function";
    plot_time(t1, x1, compose(title_fmt, title), "x1(t)");
    plot_freq(f, X1, title, "X1(t)");

    title = "SRRC pulse function";
    plot_time(t2, x2, compose(title_fmt, title), "x2(t)");
    plot_freq(f, X2, title, "X2(t)");
end