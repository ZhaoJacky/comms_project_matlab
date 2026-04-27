%{
Name: channel
Purpose: Returns an up-sampled impulse response and plots the 
frequency response of the channel.
Input: The coefficients of the impulse response and the samples 
per bit rate
Output: An up-sampled array of the impulse response and the frequency
response of the channel (not unsampled).
%}
function [h_upsampled, H, f] = channel(h, samp_rate)
    % Upsample the coefficients based on the sampling rate
    h_upsampled = upsample(h, samp_rate);

    % Computes the frequency response of the channel.
    [H, f] = freqz(h, 1, 1024, samp_rate);
end