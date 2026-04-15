%{
Name: bitgen
Purpose: Generates an array of random bits.
Inputs:
 * num_bits: bit array length [samples]
Outputs:
 * bits: an array of sent bits
%}
function bits = bitgen(num_bits)
    bits = randi([0, 1], 1, num_bits);
end