%{
Name: bitgen
Purpose: Generates an array of random bits.
Inputs:
 * num_bits: bit array length [samples]
 * seed of the random number generator.
Outputs:
 * bits: an array of sent bits
%}
function bits = bitgen(num_bits, seed)
    rng(seed);
    bits = randi([0, 1], 1, num_bits);
end