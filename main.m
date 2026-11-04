clear; close all
clc
% Set the directory where the images are stored
images_dir = 'image\';
% Get a list of all bmp images in the directory
listing = cat(1, dir(fullfile(images_dir, '*.bmp'))); 
if isempty(gcp('nocreate'))
    parpool('threads'); 
end
% Loop over each image in the directory
for i_img = 1:length(listing)
    Input = imread(fullfile(images_dir,listing(i_img).name));  
    % Extract the image name (without extension)
    [~, img_name, ~] = fileparts(listing(i_img).name);
    img_name = strrep(img_name, '_input', '');

    [result_img] =underwater_restore(Input,16,16);
    imwrite(result_img,['result\',num2str(i_img),'.bmp'])
end
