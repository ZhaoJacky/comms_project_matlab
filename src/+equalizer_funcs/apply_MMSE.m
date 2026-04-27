%{
Name: apply_MMSE
Purpose: Takes the frequency response of the MMSE equalizer and a signal
and applies the MMSE equalizer to the signal.
Inputs:
 * channel_imp: Impulse response of the channel.
 * noise_power: The noise power of the channel.
 * fs: Sampling frequency.
 * signal: The signal that the MMSE equalizer will be applied to.
Outputs:
 * outputSig: The output of the MMSE equalizer.
%}
function outputSig = apply_MMSE(channel_imp, noise_power, fs, signal)
    import equalizer_funcs.*

    L = length(signal);
    [~, ~, mmse_H, ~] = MMSE_equalizer(channel_imp, noise_power, L, fs);

    fftsig = fft(signal);
    %outputSig = ifft(mmse_H(:).' .* fftsig(:).');   
    outputSig = conv(ifft(mmse_H(:).'), signal, 'same');
end