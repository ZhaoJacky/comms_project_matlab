
%{
Name: noise
Purpose: Computes the amount of noise passing through the channel would
add to the bit stream.
Input: Bit stream array and the power of the noise.
Output: An array representing the noise.
%}
function n = gen_noise(bit_stm, power)
    % Grabs the length of the bit stream, A.K.A number of elements.
    len = numel(bit_stm);
    n = sqrt(power) * randn(1, len);
end