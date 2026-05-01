function buildingMask = building_detection_rgb(imagePath)

% ===============================
% STEP 1: Read RGB image
% ===============================
img = imread(imagePath);
img = im2double(img);

R = img(:,:,1);
G = img(:,:,2);
B = img(:,:,3);

gray = rgb2gray(img);

% ===============================
% STEP 2: Remove vegetation (RGB-based NDVI approx)
% ===============================
vegIndex = (G - R) ./ (G + R + eps);
nonVegetation = vegIndex < 0.2;

% ===============================
% STEP 3: Bright object detection (buildings are bright)
% ===============================
brightness = (R + G + B) / 3;
brightObjects = brightness > 0.55;

% ===============================
% STEP 4: Edge detection (buildings have strong edges)
% ===============================
edges = edge(gray, 'Canny');

% ===============================
% STEP 5: Combine conditions
% ===============================
buildingCandidate = brightObjects & nonVegetation & imdilate(edges, strel('disk',1));

% ===============================
% STEP 6: Morphological refinement
% ===============================
buildingMask = imfill(buildingCandidate, 'holes');
buildingMask = bwareaopen(buildingMask, 300);
buildingMask = imclose(buildingMask, strel('rectangle',[5 5]));


% ===============================
% STEP 7: Display results
% ===============================
figure;
subplot(1,3,1), imshow(img), title('Original RGB Image');
subplot(1,3,2), imshow(buildingMask), title('Detected Building Footprints');
subplot(1,3,3), imshow(labeloverlay(img, buildingMask)), ...
    title('Extracted Buildings Overlay');

end
