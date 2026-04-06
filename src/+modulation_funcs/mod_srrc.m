%{
Name: mod_srrc
Purpose: Modulates a bit stream with SRRC pulse.
Input: The SRRC pulse, the bit stream, the bit duration.
Output: A SRRC modulated bit stream.
%}
function [time_vec, mod_srrc_sig] = mod_srrc(srrc_sig, bits, T)
    % Converts the bits to symbols.
    symbols = 2 * bits - 1;

    % Creates an upsampled impulse train representing the symbols.
    impulse_train = zeros(1, length(bits) * 32);
    impulse_train(1:32:end) = symbols;

    % Modulates the bit stream with the SRRC pulse.
    mod_srrc_sig = conv(impulse_train, srrc_sig, 'same');
    time_vec = linspace(0, length(bits)*T, length(mod_srrc_sig));
end