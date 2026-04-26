%{
Name: zeropad
Purpose: Pads an array with zeros in order to reduce convolution
transients.
Inputs:
 * num_bits: desired bit array length [samples]
 * bits: bit array
Outputs:
 * padded_bits: an array of zeropadded bits
%}
function padded_bits = zeropad(num_bits, bits)
    pad_len = floor((num_bits - length(bits))/2);
    padded_bits = [zeros(1, pad_len), bits, zeros(1, pad_len)];

    if (mod(num_bits - length(bits), 2) == 1)
        padded_bits = [0, padded_bits];
    end
end