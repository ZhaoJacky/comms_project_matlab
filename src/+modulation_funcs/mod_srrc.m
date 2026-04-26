%{
Name: mod_srrc
Purpose: Modulates a bit stream with SRRC pulse.
Input: The SRRC pulse, the bit stream, the bit duration.
Output: A SRRC modulated bit stream.
%}
function [time_vec, mod_srrc_sig] = mod_srrc(srrc_sig, bits, T)
    symbols = 2 * bits - 1;
    
    pad_symbols = ceil((length(srrc_sig)-1) / 2 / 32);
    
    % Random ±1 preamble and postamble
    preamble  = 2*randi([0,1], 1, pad_symbols) - 1;
    postamble = 2*randi([0,1], 1, pad_symbols) - 1;
    all_symbols = [preamble, symbols, postamble];
    
    % Upsample to impulse train
    impulse_train = zeros(1, length(all_symbols)*32);
    impulse_train(1:32:end) = all_symbols;
    
    % Convolve and slice out only the region for real bits
    mod_srrc_sig = conv(impulse_train, srrc_sig, 'same');
    start_idx = pad_symbols*32 + 1;
    mod_srrc_sig = mod_srrc_sig(start_idx : start_idx + length(bits)*32 - 1);
    
    time_vec = linspace(0, length(bits)*T, length(mod_srrc_sig));
end