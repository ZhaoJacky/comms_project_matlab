%{
Name: centerpad
Purpose: Calculates preamble and postamble for centered padding.
Inputs:
 * x: array to pad
 * length: length to pad to
%}
function [preamble, postamble] = centerpad(x, length)
    preamble = floor((length - x)/2);

    if mod(length - x, 2) == 0
        postamble = preamble;
    else
        postamble = preamble + 1;
    end
end