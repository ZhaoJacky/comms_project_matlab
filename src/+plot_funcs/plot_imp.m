%{
Name: plot_imp
Purpose: Plots an impulse response as a function of time.
Inputs:
 * t: time array [s]
 * h: impulse response [V]
 * title: function name to use for title
 * ylabel: function name to use for ylabel
%}
function [ ] = plot_imp(t, h, title, ylabel)
    import plot_funcs.*

    titles = {{compose("Impulse response of %s", title)}};
    xlabels = {{"Time [s]"}};
    ylabels = {{compose("%s [V]", ylabel)}};
    
    make_fig(1, 1, {{t}}, {{h}}, titles, xlabels, ylabels);
end