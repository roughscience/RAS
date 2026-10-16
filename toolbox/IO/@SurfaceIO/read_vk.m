function [S, h, I, ILaser, Laser] = read_vk(filename)
% read_vk - Read data from a Keyence .vk3, .vk4, .vk6, or .vk7 file
%
% Syntax
%
%     [S, h, I, ILaser, Laser] = read_vk(filename)
%
% Description
%
%     read_vk reads a topography file from a Keyence .vk3, .vk4, .vk6,
%     or .vk7 file and imports data into a Surface instance.
%
% Input arguments
%
%     filename          string
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     S                 Surface
%     h                 structure
%     I                 uint8 array (M x N x 3) representing image map
%     ILaser            uint8 array (M x N x 3) representing image + laser
%                       map
%     Laser             double array (M x N) representing laser map
%
% Example 1
%
%     % Read a Keyence .vk3 file
%     filename = "sandblasting.vk3";
%     S = SurfaceIO.read_vk(filename);
%
% Example 2
%
%     % Read a Keyence .vk4 file (including image I)
%     filename = "sandblasting.vk4";
%     [S, h, I] = SurfaceIO.read_vk(filename);
%
% Example 2
%
%     % Read a Keyence .vk7 file (including image I, image + laser map IL,
%     laser map L)
%     filename = "sandblasting.vk7";
%     [S, h, I, IL, L] = SurfaceIO.read_vk(filename);
%
% See also: Surface, read
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 16/10/2026

arguments
    filename (1,1) string {mustBeFile}

end

% Get file extension
[~, ~, extension] = fileparts(filename);

% Route file to suitable file reader
if ismember(lower(extension), [".vk3", ".vk4"])
    if nargout >= 3
        [S, h, I, ILaser, Laser] = readVK3VK4(filename);

    else
        [S, h] = readVK3VK4(filename);

    end

elseif ismember(lower(extension), [".vk6", ".vk7"])
    if nargout >= 3
        [S, h, I, ILaser, Laser] = readVK6VK7(filename);
    
    else
        [S, h] = readVK6VK7(filename);
    
    end

end

end
%% Helper functions
function [S, h, I, ILaser, Laser] = readVK3VK4(filename)
% Read a .vk3 or .vk4 file

% Define constants
HEADER_SIZE = 12;
UNIT_SCALING_FACTOR = 1E-6; % From pm to µm

% Open file to read
fid = fopen(filename, "r");

% Check if file is opened
if ~fid
    error("RAS:File:FileCannotBeOpened", ...
        "Unable to open file " + filename + ".");

end

h = struct;

% Skip bytes reserved for header ID
fseek(fid, HEADER_SIZE, "bof");

offsets = readOffset(fid);

fseek(fid, offsets.measurementConditions, "bof");

h.measurementConditions = readMeasurementConditions(fid);

[Z, h.heightMap] = readHeightData(fid, offsets.height);

heightScalingFactor = UNIT_SCALING_FACTOR ...
                      .* h.measurementConditions.zLengthPerDigit;
Z = Z .* heightScalingFactor;

if nargout >= 3
    % Read image
    [I, h.imageMap] = readImageData(fid, offsets.colorPeak);
    
    % Read image with laser data
    [ILaser, h.imageLaserMap] = readImageData(fid, offsets.colorLight);
    
    % Read laser data
    [Laser, h.laserMap] = readHeightData(fid, offsets.light, ...
                                         rescale = true);

end

% Close file
fclose(fid);

% Create Surface instance
S = Surface();

% Fill Surface instance with header and data
[~, filename] = fileparts(filename);
S.File = filename;
S.Nx = h.heightMap.width;
S.x0 = 0;
S.dx = h.measurementConditions.xLengthPerPixel .* UNIT_SCALING_FACTOR;
S.Xunit = "µm";
S.Ny = h.heightMap.height;
S.y0 = 0;
S.dy = h.measurementConditions.yLengthPerPixel .* UNIT_SCALING_FACTOR;
S.Yunit = "µm";
S.Z = Z;
S.dz = h.measurementConditions.zLengthPerDigit .* UNIT_SCALING_FACTOR;
S.Zunit = "µm";
S.NMPpercent = 100 .* sum(isnan(S.Z), "all") ./ (S.Ny .* S.Nx);

end

function [S, h, I, ILaser, Laser] = readVK6VK7(filename)
% Read a .vk6 or .vk7 file

% Get a unique temporary directory name
[~, tempID] = fileparts(tempname);
tempDirectory = "RAS_Temp_" + tempID;

% Unzip file into the temporary directory
filenames = unzip(filename, tempDirectory);
filenames = string(filenames).';
filenames = fullfile(pwd, filenames);
cleanup = onCleanup(@() cleanUpTempDirectory(tempDirectory));

% Get the filename of the file containing the height map
dataFilename = filenames(contains(filenames, "Vk4File"));

% Check number of output arguments for performance purposes
if nargout >= 3
    % Read all data from data file
    [S, h, I, ILaser, Laser] = readVK3VK4(dataFilename);

else
    % Read only height map data and metadata from data file
    [S, h] = readVK3VK4(dataFilename);

end

% Update Surface instance name with original file name
[~, filename] = fileparts(filename);
S.File = filename;

end

function offset = readOffset(fid)
% Read the byte offset to navigate the VK3 or VK4 file

offset = struct;

offset.measurementConditions = fread(fid, 1, "uint32");

offset.colorPeak = fread(fid, 1, "uint32");
offset.colorLight = fread(fid, 1, "uint32");
offset.light = fread(fid, 1, "uint32");

% Skip 8 bytes (reserved)
fseek(fid, 8, "cof");

offset.height = fread(fid, 1, "uint32");

% Skip 8 bytes (reserved)
fseek(fid, 8, "cof");

offset.colorPeakThumb = fread(fid, 1, "uint32");
offset.colorThumb = fread(fid, 1, "uint32");
offset.lightThumb = fread(fid, 1, "uint32");
offset.heightThumb = fread(fid, 1, "uint32");
offset.assemblyInfo = fread(fid, 1, "uint32");
offset.lineMeasure = fread(fid, 1, "uint32");
offset.lineThickness = fread(fid, 1, "uint32");
offset.stringData = fread(fid, 1, "uint32");

end

function measurementConditions = readMeasurementConditions(fid)
% Read the measurement conditions

measurementConditions = struct;

measurementConditions.size = fread(fid, 1, "uint32");

measurementConditions.year = fread(fid, 1, "uint32");
measurementConditions.month = fread(fid, 1, "uint32");
measurementConditions.day = fread(fid, 1, "uint32");
measurementConditions.hour = fread(fid, 1, "uint32");
measurementConditions.minute = fread(fid, 1, "uint32");
measurementConditions.second = fread(fid, 1, "uint32");
measurementConditions.diffFromUTC = fread(fid, 1, "uint32");
measurementConditions.imageAttributes = fread(fid, 1, "uint32");
measurementConditions.userInterfaceMode = fread(fid, 1, "uint32");
measurementConditions.colorCompositeMode = fread(fid, 1, "uint32");
measurementConditions.imageLayerNumber = fread(fid, 1, "uint32");
measurementConditions.runMode = fread(fid, 1, "uint32");
measurementConditions.peakMode = fread(fid, 1, "uint32");
measurementConditions.sharpeningLevel = fread(fid, 1, "uint32");
measurementConditions.speed = fread(fid, 1, "uint32");
measurementConditions.distance = fread(fid, 1, "uint32");
measurementConditions.pitch = fread(fid, 1, "uint32");
measurementConditions.opticalZoom = fread(fid, 1, "uint32");
measurementConditions.numberOfLines = fread(fid, 1, "uint32");
measurementConditions.line0Position = fread(fid, 1, "uint32");

% Skip 12 bytes (reserved)
fseek(fid, 12, "cof");

measurementConditions.lensMagnification = fread(fid, 1, "uint32");
measurementConditions.PMTGainMode = fread(fid, 1, "uint32");
measurementConditions.PMTGain = fread(fid, 1, "uint32");
measurementConditions.PMTOffset = fread(fid, 1, "uint32");
measurementConditions.NDFilter = fread(fid, 1, "uint32");

% Skip 4 bytes (reserved)
fseek(fid, 4, "cof");

measurementConditions.persistCount = fread(fid, 1, "uint32");
measurementConditions.shutterSpeedMode = fread(fid, 1, "uint32");
measurementConditions.shutterSpeed = fread(fid, 1, "uint32");
measurementConditions.whiteBalanceMode = fread(fid, 1, "uint32");
measurementConditions.whiteBalanceRed = fread(fid, 1, "uint32");
measurementConditions.whiteBalanceBlue = fread(fid, 1, "uint32");
measurementConditions.cameraGain = fread(fid, 1, "uint32");
measurementConditions.planeCompensation = fread(fid, 1, "uint32");
measurementConditions.xyLengthUnit = fread(fid, 1, "uint32");
measurementConditions.zLengthUnit = fread(fid, 1, "uint32");
measurementConditions.xyDecimalPlace = fread(fid, 1, "uint32");
measurementConditions.zDecimalPlace = fread(fid, 1, "uint32");
measurementConditions.xLengthPerPixel = fread(fid, 1, "uint32");
measurementConditions.yLengthPerPixel = fread(fid, 1, "uint32");
measurementConditions.zLengthPerDigit = fread(fid, 1, "uint32");

% Skip 20 bytes (reserved)
fseek(fid, 20, "cof");

measurementConditions.lightLilterType = fread(fid, 1, "uint32");

% Skip 4 bytes (reserved)
fseek(fid, 4, "cof");

measurementConditions.gammaReverse = fread(fid, 1, "uint32");
measurementConditions.gamma = fread(fid, 1, "uint32");
measurementConditions.gammaCorrectionOffset = fread(fid, 1, "uint32");
measurementConditions.CCDBWOffset = fread(fid, 1, "uint32");
measurementConditions.numericalAperture = fread(fid, 1, "uint32");
measurementConditions.headType = fread(fid, 1, "uint32");
measurementConditions.PMTGain2 = fread(fid, 1, "uint32");
measurementConditions.omitColorImage = fread(fid, 1, "uint32");
measurementConditions.lensID = fread(fid, 1, "uint32");
measurementConditions.lightLUTMode = fread(fid, 1, "uint32");
measurementConditions.lightLUTIn0 = fread(fid, 1, "uint32");
measurementConditions.lightLUTOut0 = fread(fid, 1, "uint32");
measurementConditions.lightLUTIn1 = fread(fid, 1, "uint32");
measurementConditions.lightLUTOut1 = fread(fid, 1, "uint32");
measurementConditions.lightLUTIn2 = fread(fid, 1, "uint32");
measurementConditions.lightLUTOut2 = fread(fid, 1, "uint32");
measurementConditions.lightLUTIn3 = fread(fid, 1, "uint32");
measurementConditions.lightLUTOut3 = fread(fid, 1, "uint32");
measurementConditions.lightLUTIn4 = fread(fid, 1, "uint32");
measurementConditions.lightLUTout4 = fread(fid, 1, "uint32");
measurementConditions.upperPosition = fread(fid, 1, "uint32");
measurementConditions.lowerPosition = fread(fid, 1, "uint32");
measurementConditions.lightEffectiveBitDepth = fread(fid, 1, "uint32");
measurementConditions.heightEffectiveBitDepth = fread(fid, 1, "uint32");

% Convert to the right units
measurementConditions.opticalZoom = ...
    measurementConditions.opticalZoom ./ 10;
measurementConditions.lensMagnification = ...
    measurementConditions.lensMagnification ./ 10;

% Compute the measurement date and time
measurementConditions.timeStamp = datetime(...
                                  measurementConditions.year, ...
                                  measurementConditions.month, ...
                                  measurementConditions.day, ...
                                  measurementConditions.hour, ...
                                  measurementConditions.minute, ...
                                  measurementConditions.second);

end

function [Z, mapInfo] = readHeightData(fid, heightOffset, options)

arguments
    fid (1,1) double {mustBePositive}
    heightOffset (1,1) double {mustBePositive}
    options.rescale (1,1) logical = false

end

MAP_DATA_TYPE = dictionary([16 32], ["uint16", "uint32"]);

fseek(fid, heightOffset, "bof");

mapInfo.width = fread(fid, 1, "uint32");
mapInfo.height = fread(fid, 1, "uint32");
mapInfo.bitDepth = fread(fid, 1, "uint32");
mapInfo.compression = fread(fid, 1, "uint32");
mapInfo.dataByteSize = fread(fid, 1, "uint32");
mapInfo.paletteRangeMin = fread(fid, 1, "uint32");
mapInfo.paletteRangeMax = fread(fid, 1, "uint32");

% Skip 768 bytes (reserved)
fseek(fid, 768, "cof");

dataLength = mapInfo.width .* mapInfo.height;
dataType = MAP_DATA_TYPE(mapInfo.bitDepth);

Z = fread(fid, dataLength, dataType);
Z = reshape(Z, [mapInfo.width mapInfo.height]);

% Rotate map to get the correct orientation
Z = rot90(Z, 1);

Z = flipud(Z);

if options.rescale
    Z = Z ./ double(intmax(dataType));

end

end

function [I, imageInfo] = readImageData(fid, imageOffset)

fseek(fid, imageOffset, "bof");

imageInfo = struct;

imageInfo.width = fread(fid, 1, "uint32");
imageInfo.height = fread(fid, 1, "uint32");
imageInfo.bitDepth = fread(fid, 1, "uint32");
imageInfo.compression = fread(fid, 1, "uint32");
imageInfo.dataByteSize = fread(fid, 1, "uint32");

numberOfImageLayers = 3;
dataLength = imageInfo.width .* imageInfo.height .* numberOfImageLayers;
dataType = "uint8=>uint8";

I = fread(fid, dataLength, dataType);

% Reshape data in C-order (contrary to MATLAB default F-order)
n = imageInfo.width;
m = imageInfo.height;
p = numberOfImageLayers;
I = permute(reshape(I, p, n, m), [2, 3, 1]);

% Change color plane order from BGR to RGB
% Reorder color planes
I = I(:,:,[3, 2, 1]);

% Rotate map to get the correct orientation
I = rot90(I, 1);

I = flipud(I);

end

function cleanUpTempDirectory(directoryPath)
% Delete temporary directory
rmdir(directoryPath, "s");

end