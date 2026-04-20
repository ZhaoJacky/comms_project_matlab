%{
Name: channel
Purpose: Returns an up-sampled impulse response and plots the 
frequency response of the channel.
Input: The samples per bit rate and a boolean of whether the plots should
be generated.
Output: An up-sampled array of the impulse response and the frequency
response of the channel.
%}
function [h_upsampled, H, f] = channel(samp_rate)
    % Define the coefficients of the impulse response in an array.
    h = [1, 1/2, 3/4, -2/7];

    % Upsample the coefficients based on the sampling rate
    h_upsampled = upsample(h, samp_rate);

    % Computes the frequency response of the channel.
    [H, f] = freqz(h, 1, 1024, samp_rate);
end