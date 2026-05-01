function main_ui
% UI wrapper for existing building_detection_rgb function
% DOES NOT modify algorithm or thresholds

% -----------------------------
% Create UI window
% -----------------------------
fig = uifigure('Name','Building Footprint Detection',...
               'Position',[100 100 1000 520]);

% Axes for original image
ax1 = uiaxes(fig,'Position',[50 130 400 300]);
title(ax1,'Original Image');

% Axes for detected buildings
ax2 = uiaxes(fig,'Position',[550 130 400 300]);
title(ax2,'Detected Building Footprints');

% Load Image button
uibutton(fig,'Text','Load Image',...
    'Position',[220 50 140 40],...
    'ButtonPushedFcn',@loadImage);

% Detect button
uibutton(fig,'Text','Detect Buildings',...
    'Position',[650 50 160 40],...
    'ButtonPushedFcn',@detectBuildings);

% Store image path
imgPath = '';

% -----------------------------
% Load Image Callback
% -----------------------------
    function loadImage(~,~)
        [file, path] = uigetfile({'*.jpg;*.png','Image Files'});
        if isequal(file,0)
            return;
        end
        imgPath = fullfile(path,file);
        img = imread(imgPath);
        imshow(img,'Parent',ax1);
        title(ax1,'Original Image');
        cla(ax2);
    end

% -----------------------------
% Detect Buildings Callback
% -----------------------------
    function detectBuildings(~,~)
        if isempty(imgPath)
            uialert(fig,'Please load an image first','No Image');
            return;
        end

        % ---- CALL YOUR EXISTING FUNCTION ----
        buildingMask = building_detection_rgb(imgPath);

        % ---- DISPLAY RESULT (UI ONLY) ----
        img = imread(imgPath);
        overlay = labeloverlay(img, buildingMask);
        imshow(overlay,'Parent',ax2);
        title(ax2,'Detected Building Footprints');
    end
end
