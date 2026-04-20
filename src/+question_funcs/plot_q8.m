%{
Name: plot_q8
Purpose: Plots the impulse response of the half-sine and SRRC pulses and
their frequency responses.
Inputs:
 * t1: Time vector for half-sine matched filter impulse response.
 * t2: Time vector for SRRC matched filter impulse response.
 * f: Frequency vector
 * x1: Impulse response of half-sine matched filter.
 * x2: Impulse response of SRRC matched filter.
 * H1: Frequency response of half-sine matched filter.
 * H2: Frequency response of SRRC matched filter.
%}
function [] = plot_q8(t1, t2, f, x1, x2, H1, H2)
    import plot_funcs.*

    plot_time(t1, x1, 'Impulse Response of Half-Sine Matched Filter', 'Amplitude');
    plot_time(t2, x2, 'Impulse Response of SRRC Matched Filter', 'Amplitude');
    
    
    plot_freq(f, H1, 'Half-Sine Matched Filter');
    plot_freq(f, H2, 'SRRC Matched Filter');

end