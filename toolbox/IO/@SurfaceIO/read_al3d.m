function [S, h] = read_al3d(SIO, filename)
% read_sur - Read data from an Alicona .al3d file
%
% Syntax
%
%     [S, h] = read_al3d(SIO, filename)
%
% Description
%
%     read_sur reads a topography file from an Alicona .al3d file and 
%     imports data into a Surface instance
%
% Input arguments
%
%     SIO      SurfaceIO instance (SurfaceIO)
%     filename string
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     S      Surface instance (Surface)
%     h      Structure
%
% Example 1
%
%     % Read an Alicona .al3d file
%     filename = "sandblasting.al3d"
%     S = SIO.read_al3d(filename);
%
% See also: Surface, read
%
% References: 
%
%     Work from Martin Baiker
%
% Author: R. Guibert
% Date: 19/04/2025

arguments
    SIO SurfaceIO
    filename string {mustBeFile} 
end

%% Core .sur file reading
pathname = fileparts(filename);
fid = fopen(filename, 'r');

h = struct;
h = struct;

%% Read the header

% Determine the key-value pair
tmp   = char(fread(fid, 17, 'char'));
tmp2  = find(uint8(tmp') == 0);
h.Type   = string(tmp(1:tmp2-1)');

% Determine the key-value pair
tmp   = char(fread(fid, 52, 'char'));
tmp2  = find(uint8(tmp(21:50)') ~= 0);
value = tmp(tmp2 + 20)';
h.Version = string(value);

% Determine the key-value pair
tmp   = char(fread(fid, 52, 'char'));
tmp2  = find(uint8(tmp(21:50)') ~= 0);
value = tmp(tmp2 + 20)';
h.Counter = str2double(value);


for tag_num = 1:1:h.Counter
    tmp = char(fread(fid, 52, 'char'));
    
    % Determine the key-value pair
    tmp2  = find(uint8(tmp(1:20)') ~= 0);
    key   = tmp(tmp2)';
    tmp2  = find(uint8(tmp(21:50)') ~= 0);
    value = tmp(tmp2 + 20)';
    
    h.(sprintf('%s', key)) = str2double(value);
end

% Read the comment
h.Comment = fread(fid, 256, '*char');

%% Read the icon data
% Check if there is an icon in the data file
if h.IconOffset > 0
    status              = fseek(fid, h.IconOffset, 'bof');
    icon_data           = zeros(152, 150, 3, 'uint8');
    icon_data(:,:,1)    = reshape(fread(fid, 22800, 'uint8'), ...
                               152, 150);
    icon_data(:,:,2)    = reshape(fread(fid, 22800, 'uint8'), ...
                               152, 150);
    icon_data(:,:,3)    = reshape(fread(fid, 22800, 'uint8'), ...
                               152, 150);
    h.Icon           = icon_data;
else

    % Check if there is an icon file in the current directory
    if exist(fullfile(pathname, 'icon.bmp'), 'file')
        icon_data = imread(fullfile(pathname, 'icon.bmp'));
        h.Icon = icon_data;
    end
end
    


%% Read the depth data
if h.DepthImageOffset > 0
    %status          = fseek(fid, str2double(tags.DepthImageOffset), 'bof');
    rows            = h.Rows;

    % The columns should be calculated instead of taking the amount from
    % the tag, because if the amount of columns is not dividable by 8, the 
    % remaining columns will be padded so that the total amount is
    % dividable by 8    
    if h.TextureImageOffset == 0 
        fseek(fid, 0, 'eof');
        cols    = (ftell(fid) - h.DepthImageOffset)./(4 * rows); 
    else
        cols    = (h.TextureImageOffset - h.DepthImageOffset)./(4 * rows); 
    end        
    
    % Cols is the x-dimension and rows the y-dimension
    fseek(fid, h.DepthImageOffset, 'bof');
    depth_data = reshape(fread(fid, cols * rows, 'float'), cols, rows); 
    % depth_data      = depth_data(1:end-(cols - h.Cols), :);

    depth_data   = rot90(depth_data);
    depth_data(depth_data > 10000) = nan;
    depth_data = depth_data .* 1E6;
    depth_data = flipud(depth_data);

end

%% Read the texture data
% Check if there is a texture image in the data file
if h.TextureImageOffset > 0
    %status              = fseek(fid, str2double(tags.TextureImageOffset), 'bof');

    rows            = h.Rows;

    if strcmp(h.TexturePtr, '0;1;2')
        amount_of_planes = 4;
    else
        amount_of_planes = 1;
    end

    fseek(fid, 0, 'eof');
    cols    = (ftell(fid) - h.TextureImageOffset)./(amount_of_planes * rows); 

    fseek(fid, h.TextureImageOffset, 'bof');
    texture_data        = zeros(cols, rows, amount_of_planes, 'uint8');
    for plane = 1:1:amount_of_planes
        texture_data(:,:,plane) = reshape(fread(fid, cols * rows, 'uint8'), ...
                                          cols, rows);
    end                       

    texture_data        = texture_data(1:end-(cols - ...
                                    str2double(h.Cols)), :, :);                   

    %texture_data        = permute(texture_data, [2 1 3]);
    % ans = fread(fid, inf, 'uint8'); 
    % position = ftell(fid);

    h.TextureData        = texture_data(:,:,1:3);
    h.TextureData = flipud(h.TextureData);
    h.QualityMap         = texture_data(:,:,4);
    h.QualityMap = flipud(h.QualityMap);
    %data.TextureAlignment   = texture_alignment;

else
    % Check if there is a texture image in the current directory
    if exist(fullfile(pathname, 'texture.bmp'), 'file')        
        texture_data     = imread(fullfile(pathname, 'texture.bmp'));
        % Bring the data in an image coordinate frame    
        %data.TextureData = uint8(mirror(texture_data, 'y-axis'));
        h.TextureData = texture_data;
        h.TextureData(:,:,1) = uint8(h.TextureData(end:-1:1, :, 1));
        h.TextureData(:,:,2) = uint8(h.TextureData(end:-1:1, :, 2));
        h.TextureData(:,:,3) = uint8(h.TextureData(end:-1:1, :, 3));
        h.TextureData = flipud(h.TextureData);
    end
    if exist(fullfile(pathname, 'texture.png'), 'file')        
        texture_data     = imread(fullfile(pathname, 'texture.png'));
        % Bring the data in an image coordinate frame   
        %data.TextureData = uint8(mirror(texture_data, 'y-axis'));
        h.TextureData = texture_data;
        h.TextureData(:,:,1) = uint8(h.TextureData(end:-1:1, :, 1));
        h.TextureData(:,:,2) = uint8(h.TextureData(end:-1:1, :, 2));
        h.TextureData(:,:,3) = uint8(h.TextureData(end:-1:1, :, 3));
        h.TextureData = flipud(h.TextureData);
    end  

    if exist(fullfile(pathname, 'qualitymap.bmp'), 'file')
        qualitymap      = imread(fullfile(pathname, 'qualitymap.bmp'))';
        % Bring the data in an image coordinate frame
        h.QualityMap = uint8(rot90(qualitymap));
        h.QualityMap = flipud(h.QualityMap);
    end

    if exist(fullfile(pathname, 'qualitymap.png'), 'file')
        qualitymap      = imread(fullfile(pathname, 'qualitymap.png'))';
        % Bring the data in an image coordinate frame 
        h.QualityMap = uint8(rot90(qualitymap));
        h.QualityMap = flipud(h.QualityMap);
    end
end

% Close file
fclose(fid);

% Create empty Surface instance
S = Surface();

% Fill Surface instance with header and data
[~, filename] = fileparts(filename);
S.File = string(filename);
S.Nx = h.Cols;
S.x0 = 0;
S.dx = h.PixelSizeXMeter .* 1E6;
S.Xunit = "µm";
S.Ny = h.Rows;
S.y0 = 0;
S.dy = h.PixelSizeYMeter .* 1E6;
S.Yunit = "µm";
S.dz = determinedz(depth_data);
S.Z = depth_data;
S.Zunit = "µm";
S.NMPpercent = 100 .* sum(isnan(S.Z), 'all') ./ (S.Ny .* S.Nx);

end

%% Helper function
function dz = determinedz(Z)
% Determine the value of Z-resolution dz
cumZ = sort(Z(:));
cumdif = diff(cumZ);
cumdif = cumdif(abs(cumdif) > 0);
dz = min(cumdif);

end