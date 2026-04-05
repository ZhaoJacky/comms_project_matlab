
%{
Name: convert
Purpose: Takes a processed image and converts it into a bit stream.
Input: Processed image.
Output: A row vector representing the bit stream.
%}
function convert = convert(img)
    % Reshape the image into a column vector.
    col_vec = permute(img, [3, 1, 2]);
    col_vec = reshape(col_vec, [], 1);
    
    % Convert the column vector from integers to bits.
    bit_stm = de2bi(col_vec, 8, 'left-msb');

    % Flatten the bit stream into a row vector.
    bit_stm = bit_stm(:)';
    
    convert = bit_stm;
end