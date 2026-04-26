%{
Name: postprocess
Purpose: Invert the DCT blocks and rescale the image using the
pre-processing scaling values.
Input: A 3D array of 8x8 DCT blocks.
Output: The recovered image.
%}
function image = postprocess(blocks, min_val, max_val)
    image = blocks * (max_val - min_val) + min_val;
    image = blockproc(image, [8,8], @(b) idct2(b.data));
end