%{
name: plot_q2
purpose: creates plots for question 2.
inputs:
 * t1: time array for half-sine pulse [s]
 * g1: modulated bits for half-sine pulse [V]
 * t2: time array for SRRC pulse [s]
 * g2: modulated bits for SRRC pulse [V]
%}
function [ ] = plot_q2(t1, g1, t2, g2, bits)
    import plot_funcs.*
    bit_str = num2str(bits);
    title_fmt = "%s Modulated Bits: [%s]";
    plot_time(t1, g1, compose(title_fmt, "Half-sine", bit_str), "Amplitude");
    plot_time(t2, g2, compose(title_fmt, "SRRC", bit_str), "Amplitude");
end