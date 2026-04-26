
%{
Name: preprocess
Purpose: Takes the given image and preprocesses it.
Input: Image that the user desires to preprocess.
Output: A 3D array, the linear scaling values, and the values used for
padding the image.
%}
function [preprocess, min_val, max_val, pad_rows, pad_cols] = preprocess(file)
    image = imread(file); % Reads the image into an array of type uint8.

    % Convert the image to grayscale if the image is in color.
    if size(image, 3) == 3
        image = rgb2gray(image);
    end

    image = im2double(image); % Converts the image into a double.

    % Pad the array to make the rows and columns divisible by 8.
    [rows, cols, ~] = size(image);
    pad_rows = ceil(rows/8) * 8;
    pad_cols = ceil(cols/8) * 8;
    image = padarray(image, [pad_rows - rows, pad_cols - cols], 'post');

    % Splits the image into 8x8 blocks and then applys the 2D DCT on each
    % block.
    block_image = blockproc(image, [8,8], @(b) dct2(b.data));

    % Scales the values in the image to between 0 and 1.
    min_val = min(block_image, [], 'all');
    max_val = max(block_image, [], 'all');
    norm_img = (block_image - min_val) / (max_val - min_val);
    
    % Calculates the size of the third dimension of the 3D array.
    third_dim = (pad_rows * pad_cols) / 64;

    % Reshape the quantized image to a 3D array
    quant_img = im2uint8(norm_img);
    quant_img = reshape(quant_img, [8, pad_rows/8, 8, pad_cols/8]);
    quant_img = permute(quant_img, [1, 3, 2, 4]);
    quant_img = reshape(quant_img, [8, 8, third_dim]);

    % Returns the processed image.
    preprocess = quant_img;
end