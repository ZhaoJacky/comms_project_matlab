%{
Name: detector
Purpose: Translates sampled output into detected bits.
Inputs:
 * sampled_output1: sampled mmse equalizer output for half-sine function
 * sampled_output2: sampled mmse equalizer output for srrc function
Outputs:
 * detected_bits1: detected bits for half-sine function
 * detected_bits2: detected bits for srrc function
%}
function [detected_bits1, detected_bits2, bit_matrix1, bit_matrix2] = detector(sampled_output1, sampled_output2)
    mask1 = sampled_output1 > 0;
    mask2 = sampled_output2 > 0;
    detected_bits1 = zeros(1, length(sampled_output1));
    detected_bits1(mask1) = 1;
    detected_bits2 = zeros(1, length(sampled_output2));
    detected_bits2(mask2) = 1;

    bit_matrix1 = reshape(detected_bits1, 8, []);
    bit_matrix2 = reshape(detected_bits2, 8, []);
    
    bit_matrix1 = permute(bit_matrix1, [2, 1]);
    bit_matrix2 = permute(bit_matrix2, [2, 1]);

end