%{
Name: plot_q5
Purpose: Creates plots for question 5.
Inputs:
 * h: upsampled channel impulse response [V]
 * H: upsampled channel frequency response [V]
 * f: frequency response [Hz]
%}
function [] = plot_q5(H, f)
    import plot_funcs.*
    plot_freq(f, H, 'channel')
end