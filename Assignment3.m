clc; clear; close all;

% Read Image (grayscale / single channel)
img = imread('Picture1.gif');  % Replace with your given/low contrast image
if size(img, 3) == 3
    img = rgb2gray(img); % Convert to grayscale if RGB
end

% Show original image
figure; imshow(img); title('Original Image');

% Compute Histogram
[counts, bins] = imhist(img);

% Normalize Histogram (PDF)
pdf = counts / numel(img);

% Compute Cumulative Distribution Function (CDF)
cdf = cumsum(pdf);

% Mapping Function (scale to 0–255)
cdf_scaled = round(cdf * 255);

% Apply Mapping
equalized_img = cdf_scaled(double(img) + 1);

% Show equalized image (our implementation)
figure; imshow(uint8(equalized_img)); title('Equalized Image (Manual Code)');

% Histogram Equalization using MATLAB histeq
histeq_img = histeq(img);

% Show histeq image
figure; imshow(histeq_img); title('Equalized Image (histeq)');

%Plotting
% Original Histogram
figure;
subplot(2,2,1);
imhist(img);
title('Original Histogram');

% CDF of original
subplot(2,2,2);
plot(bins, cdf, 'LineWidth', 2); grid on;
title('Original CDF');

% Equalized Histogram (manual)
subplot(2,2,3);
imhist(uint8(equalized_img));
title('Equalized Histogram (Manual)');

% Equalized Histogram (histeq)
subplot(2,2,4);
imhist(histeq_img);
title('Equalized Histogram (histeq)');

