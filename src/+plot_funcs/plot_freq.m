%{
Name: plot_freq
Purpose: Plots the magnitude and phase of a frequency response as 
         function of frequency.
Inputs:
 * f: frequency array [Hz]
 * H: shifted frequency response [V]
 * title: function name to use for title
 * ylabel: function name to use for ylabel
%}
function [ ] = plot_freq(f, H, title, ylabel)
    import plot_funcs.*

    x = {{f}, {f}};
    y = {{20*log10(abs(H))}, {angle(H)}};

    title_fmt = "%s response of %s";
    titles = {
        {compose(title_fmt, "Magnitude", title)};
        {compose(title_fmt, "Phase", title)};
    };

    xlabel = {"Frequency [Hz]"};
    xlabels = {xlabel, xlabel};

    ylabels = {
        {compose("|%s| [dB]", ylabel)};
        {compose("arg(%s) [rads]", ylabel)};
    };

    make_fig(2, 1, x, y, titles, xlabels, ylabels);
end