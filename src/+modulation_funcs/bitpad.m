%{
Name: bitpad
Purpose: Pads an array with random bits.
Inputs:
 * x: array to pad
 * preamble: preamble length
 * postamble: postamble length
%}
function y = bitpad(x, preamble, postamble, seed)
    import modulation_funcs.*

    y = [bitgen(preamble, seed), x, bitgen(postamble, seed)];
end