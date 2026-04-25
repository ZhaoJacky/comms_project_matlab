%{
Name: mod_hs
Purpose: Modulates a bit stream with half-sine pulse.
Input: The half-sine pulse, the bit stream, the bit duration.
Output: A half-sine modulated bit stream.
%}
function [time_vec, mod_hs_sig] = mod_hs(hs_sig, bits, T)
    % Converts the bits to symbols.
    symbols = 2 * bits - 1;

    % Modulates the bit stream with the half-sine pulse.
    mod_hs_sig = kron(symbols, hs_sig);
    
    time_vec = linspace(0, length(bits)*T, length(mod_hs_sig));
end