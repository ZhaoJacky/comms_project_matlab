%{
Name: plot_data
Purpose: Plots data on a subplot.
Inputs:
 * m: # of subplot rows
 * n: # of subplot columns
 * p: position of current subplot
 * x: cell array of x data arrays
 * y: cell array of y data arrays
 * plt_title: subplot title
 * plt_xlabel: subplot x-axis label
 * plt_ylabel: subplot y-axis label
%}
function [ ] = plot_data(x, y, plt_title, plt_xlabel, plt_ylabel)
    % plot data
    disp(x);
    for ii = 1:length(x)
        plot(x{ii}, y{ii});
    end

    % label subplot
    title(plt_title);
    xlabel(plt_xlabel);
    ylabel(plt_ylabel);
    grid on;
end