
%{
Name: preprocess_image
Purpose: Takes the given image and preprocesses it.
Input: Image that the user desires to preprocess.
Output: A 3D array.
%}
function processed_img = preprocess_image(file)
    image = imread(file);
    processed_img = image;
end