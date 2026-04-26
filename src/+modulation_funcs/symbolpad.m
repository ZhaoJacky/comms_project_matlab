%{
Name: symbolpad
Purpose: Pads an array with random symbols.
Inputs:
 * x: array to pad
 * preamble: preamble length
 * postamble: postamble length
%}
function y = symbolpad(x, preamble, postamble, seed)
    import modulation_funcs.*

    y = [2*bitgen(preamble, seed)-1, x, 2*bitgen(postamble, seed)-1];
end