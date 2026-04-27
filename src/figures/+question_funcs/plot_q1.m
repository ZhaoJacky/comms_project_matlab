%{
name: plot_q1
purpose: Creates plots for question 1.
inputs:
 * f: frequency array [Hz]
 * t1: time array for half-sine pulse [s]
 * x1: impulse response for half-sine pulse [V]
 * X1: shifted frequency response for half-sine pulse [V]
 * t2: time array for SRRC pulse [s]
 * x2: impulse response for SRRC pulse [V]
 * X2: shifted frequency response for SRRC pulse [V]
outputs: none
%}
function [ ] = plot_q1(f, t1, x1, X1, t2, x2, X2)
    import plot_funcs.*

    title_fmt = "Impulse response of %s";

    title = "half-sine pulse function";
    plot_time(t1, x1, compose(title_fmt, title), "Amplitude");
    plot_freq(f, X1, title);

    title = sprintf("SRRC pulse function (K=%d, alpha=%.2f)", 6, 0.5);
    plot_time(t2, x2, compose(title_fmt, title), "Amplitude");
    plot_freq(f, X2, title);
end