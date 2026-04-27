%{
Name: convert
Purpose: Takes a processed image and converts it into a bit stream.
Input: Processed image.
Output: A row vector representing the bit stream.
%}
function convert = convert(img)

    img = double(img);
    % Reshape the image into a column vector.
    col_vec = permute(img, [3, 1, 2]);
    col_vec = reshape(col_vec, [], 1);
    
    % Convert the column vector from integers to bits.
    bit_stm = int2bit(col_vec, 8);
    bit_stm = reshape(bit_stm, 8, []).';

    % Flatten the bit stream into a row vector.
    convert = bit_stm(:)';

end