%{
Name: zeropad
Purpose: Pads an array with zeros in order to reduce convolution
transients.
Inputs:
 * x: array to pad
 * preamble: number of zeros to add in front of array
 * postamble: number of zeros to add in back of array
Outputs:
 * y: array after padding
%}
function y = zeropad(x, preamble, postamble)
    y = [zeros(1, preamble), x, zeros(1, postamble)];
end