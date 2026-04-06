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
function [ ] = plot_single(x, y, plot_title, plot_xlabel, plot_ylabel)
    figure;
    plot(x, y);
    title(plot_title);
    xlabel(plot_xlabel);
    ylabel(plot_ylabel);
    grid on;