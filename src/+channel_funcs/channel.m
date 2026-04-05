
%{
Name: channel
Purpose: Returns an up-sampled impulse response and plots the 
frequency response of the channel.
Input: The samples per bit rate and a boolean of whether the plots should
be generated.
Output: An up-sampled array of the impulse response.
%}
function h_upsampled = channel(samp_rate, plot_boolean)
    % Define the coefficients of the impulse response in an array.
    h = [1, 1/2, 3/4, -2/7];

    % Upsample the coefficients based on the sampling rate
    h_upsampled = upsample(h, samp_rate);

    % Computes the frequency response of the channel.
    [H, f] = freqz(h, 1, 1024, samp_rate);

    % Plots the frequency response if the plot parameter is true.
    if plot_boolean
        % Plots the magnitude response of the channel.
        figure;
        subplot(2, 1, 1);
        plot(f, 20*log10(abs(H)));
        title('Magnitude Response of the Channel');
        xlabel('Frequency (Hz)');
        ylabel('Magnitude (dB)');
        grid on;

        % Plots the phase response of the channel.
        subplot(2, 1, 2);
        plot(f, angle(H));
        title('Phase Response of the Channel');
        xlabel('Frequency (Hz)');
        ylabel('Phase (radians)');
        grid on;
    end
   
end