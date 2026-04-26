%{
Name: plot_imp
Purpose: Plots a single data array as a function of time.
Inputs:
 * t: time array [s]
 * h: data array [V]
 * title: plot title
 * ylabel: function name to use for ylabel
%}
function [ ] = plot_time(t, h, title, ylabel)
    import plot_funcs.*

    xlabels = {{"Normalized Time (t/T)"}};
    ylabels = {{compose("%s [V]", ylabel)}};
    
    make_fig(1, 1, {{t}}, {{h}}, {{title}}, xlabels, ylabels);
end