%{
Name: plot_single
Purpose: Plots a single function.
Inputs:
 * x: x array to be plotted
 * y: y array to be plotted
 * title: graph title
 * xlabel: x axis label
 * ylabel: y axis label
Notes: will likely merge into a more general plotting function once that is
       necessary.
%}
function [ ] = plot_single(x, y, plt_title, plt_xlabel, plt_ylabel)
    figure;
    plot(x, y);
    title(plt_title);
    xlabel(plt_xlabel);
    ylabel(plt_ylabel);
    grid on;
end