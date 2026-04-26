%{
Name: reverse_convert
Purpose: Convert a matrix into a vector of integers. Then take
those vector of integers and reshape it into the 8x8 DCT blocks of 
the image.
Input: A matrix of bits
Output: A 3D array of 8x8 DCT blocks.
%}
function image_array = reverse_convert(matrix, pad_rows, pad_cols)
    int_vec = bi2de(matrix, 'left-msb');

    third_dim = (pad_rows * pad_cols) / 64;

    blocks = reshape(int_vec, [8, 8, third_dim]);
    blocks = reshape(blocks, [8, 8, pad_rows/8, pad_cols/8]);
    blocks = permute(blocks, [1, 2, 3, 4]);
    
    image_array = reshape(blocks, [pad_rows, pad_cols]);
end