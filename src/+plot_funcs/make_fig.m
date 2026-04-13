%{
Name: make_fig
Purpose: Creates a figure with subplots.
Inputs:
 * m: # of subplot rows
 * n: # of subplot columns
 * x: cell array of x data
 * y: cell array of y data
 * titles: cell array of subplot titles
 * xlabels: cell array of subplot x-axis labels
 * ylabels: cell array of subplot y-axis labels 
%}
function [ ] = make_fig(m, n, x, y, titles, xlabels, ylabels)
    import plot_funcs.*

    figure;
    for ii = 1:(m*n)
        subplot(m, n, ii);
        plot_data( ...
            x{ii}, y{ii}, titles{ii}, xlabels{ii}, ylabels{ii});
    end
end