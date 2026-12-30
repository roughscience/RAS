function [S, h, I, ILaser, Laser] = parse_vk(filename)
% parse_vk - Read data from a Keyence .vk3, .vk4, .vk6, or .vk7 file
%
% Syntax
%
%     [S, h, I, ILaser, Laser] = SurfaceIO.parse_vk(filename)
%
% Description
%
%     parse_vk reads a topography file from a Keyence .vk3, .vk4, .vk6,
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
%     S = SurfaceIO.parse_vk(filename);
%
% Example 2
%
%     % Read a Keyence .vk4 file (including image I)
%     filename = "sandblasting.vk4";
%     [S, h, I] = SurfaceIO.parse_vk(filename);
%
% Example 3
%
%     % Read a Keyence .vk7 file (including image I, image + laser map IL
%     and laser map L)
%     filename = "sandblasting.vk7";
%     [S, h, I, IL, L] = SurfaceIO.parse_vk(filename);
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
        % Read all data from data file
        [S, h, I, ILaser, Laser] = readVK3VK4(filename);

    else
        % Read only height map data and metadata from data file
        [S, h] = readVK3VK4(filename);

    end

elseif ismember(lower(extension), [".vk6", ".vk7"])
    if nargout >= 3
        % Read all data from data file
        [S, h, I, ILaser, Laser] = readVK6VK7(filename);
    
    else
        % Read only height map data and metadata from data file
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
if fid == -1
    % Raise error if file is not opened
    error("RAS:File:FileCannotBeOpened", ...
          "Unable to open file " + filename + ".");

end

% Create header structure
h = struct;

% Skip bytes reserved for header ID
fseek(fid, HEADER_SIZE, "bof");

% Get the list of offsets of each section in the file
offsets = readOffset(fid);

% Read measurement conditions metadata
h.measurementConditions = readMeasurementConditions(fid, ...
                                        offsets.measurementConditions);

% Read string data metadata
h.stringData = readStringData(fid, offsets.stringData);

% Read height map data
[Z, h.heightMap] = readHeightData(fid, offsets.height);

% Rescale height map to µm
heightScalingFactor = UNIT_SCALING_FACTOR ...
                      .* h.measurementConditions.zLengthPerDigit;
Z = Z .* heightScalingFactor;

if nargout >= 3
    % Read image and metadata
    [I, h.imageMap] = readImageData(fid, offsets.colorPeak);
    
    % Read image with laser data and metadata
    [ILaser, h.imageLaserMap] = readImageData(fid, offsets.colorLight);
    
    % Read laser data and metadata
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
S.xUnit = "µm";
S.Ny = h.heightMap.height;
S.y0 = 0;
S.dy = h.measurementConditions.yLengthPerPixel .* UNIT_SCALING_FACTOR;
S.yUnit = "µm";
S.Z = Z;
S.dz = h.measurementConditions.zLengthPerDigit .* UNIT_SCALING_FACTOR;
S.zUnit = "µm";

end

function [S, h, I, ILaser, Laser] = readVK6VK7(filename)
% Read a .vk6 or .vk7 file

% Define constant value
TOPOGRAPHY_FILENAME = "Vk4File";

% Get a unique temporary directory name
[~, tempID] = fileparts(tempname);
tempDirectory = fullfile(tempdir, "RAS_TEMP_" + tempID);

% Unzip file into the temporary directory
filenames = unzip(filename, tempDirectory);
filenames = string(filenames).';
cleanup = onCleanup(@() cleanUpTempDirectory(tempDirectory));

% Get the filename of the file containing the height map
idx = find(contains(filenames, TOPOGRAPHY_FILENAME), 1);
if isempty(idx)
    % Raise error if no internal file name matches
    error("RAS:File:MissingFileInArchive", ...
          " File """ + TOPOGRAPHY_FILENAME + ...
          """ not found in the archive " + filename + ".");

end
dataFile = filenames(idx);

% Check number of output arguments for performance purposes
if nargout >= 3
    % Read all data from data file
    [S, h, I, ILaser, Laser] = readVK3VK4(dataFile);

else
    % Read only height map data and metadata from data file
    [S, h] = readVK3VK4(dataFile);

end

% Update Surface instance name with original file name
[~, filename] = fileparts(filename);
S.File = filename;

end

function offset = readOffset(fid)
% Read the byte offset to navigate the VK3 or VK4 file

% Create header structure
offset = struct;

% Read file section offsets
offset.measurementConditions = fread(fid, 1, "uint32");
offset.colorPeak = fread(fid, 1, "uint32");
offset.colorLight = fread(fid, 1, "uint32");
offset.light = fread(fid, 1, "uint32");

% Skip 8 bytes (reserved)
fseek(fid, 8, "cof");

% Read file section offsets
offset.height = fread(fid, 1, "uint32");

% Skip 8 bytes (reserved)
fseek(fid, 8, "cof");

% Read file section offsets
offset.colorPeakThumb = fread(fid, 1, "uint32");
offset.colorThumb = fread(fid, 1, "uint32");
offset.lightThumb = fread(fid, 1, "uint32");
offset.heightThumb = fread(fid, 1, "uint32");
offset.assemblyInfo = fread(fid, 1, "uint32");
offset.lineMeasure = fread(fid, 1, "uint32");
offset.lineThickness = fread(fid, 1, "uint32");
offset.stringData = fread(fid, 1, "uint32");

end

function measurementConditions = readMeasurementConditions(fid, ...
                                    measurementConditionsOffset)
% Read the measurement conditions

% Go the measurement conditions file section
fseek(fid, measurementConditionsOffset, "bof");

% Create header structure
measurementConditions = struct;

% Read measurement conditions metadata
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

% Read measurement conditions metadata
measurementConditions.lensMagnification = fread(fid, 1, "uint32");
measurementConditions.PMTGainMode = fread(fid, 1, "uint32");
measurementConditions.PMTGain = fread(fid, 1, "uint32");
measurementConditions.PMTOffset = fread(fid, 1, "uint32");
measurementConditions.NDFilter = fread(fid, 1, "uint32");

% Skip 4 bytes (reserved)
fseek(fid, 4, "cof");

% Read measurement conditions metadata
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

% Read measurement conditions metadata
measurementConditions.lightLilterType = fread(fid, 1, "uint32");

% Skip 4 bytes (reserved)
fseek(fid, 4, "cof");

% Read measurement conditions metadata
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
% Read height map data and metadata

arguments
    fid (1,1) double {mustBePositive}
    heightOffset (1,1) double {mustBePositive}
    options.rescale (1,1) logical = false

end

% Define constants
MAP_DATA_TYPE = dictionary([16 32], ["uint16", "uint32"]);

% Go the height map file section
fseek(fid, heightOffset, "bof");

% Create header structure
mapInfo = struct;

% Read height map metadata
mapInfo.width = fread(fid, 1, "uint32");
mapInfo.height = fread(fid, 1, "uint32");
mapInfo.bitDepth = fread(fid, 1, "uint32");
mapInfo.compression = fread(fid, 1, "uint32");
mapInfo.dataByteSize = fread(fid, 1, "uint32");
mapInfo.paletteRangeMin = fread(fid, 1, "uint32");
mapInfo.paletteRangeMax = fread(fid, 1, "uint32");

% Skip 768 bytes (reserved)
fseek(fid, 768, "cof");

% Get height map size and data type
dataLength = mapInfo.width .* mapInfo.height;
dataType = MAP_DATA_TYPE(mapInfo.bitDepth);

% Read height map
Z = fread(fid, dataLength, dataType);
Z = reshape(Z, [mapInfo.width mapInfo.height]);

% Rotate map to get the correct orientation
Z = rot90(Z, 1);
Z = flipud(Z);

% Rescale height map if required
if options.rescale
    Z = Z ./ double(intmax(dataType));

end

end

function [I, imageInfo] = readImageData(fid, imageOffset)
% Read image data and metadata

% Go the image file section
fseek(fid, imageOffset, "bof");

% Create header structure
imageInfo = struct;

% Read image metadata
imageInfo.width = fread(fid, 1, "uint32");
imageInfo.height = fread(fid, 1, "uint32");
imageInfo.bitDepth = fread(fid, 1, "uint32");
imageInfo.compression = fread(fid, 1, "uint32");
imageInfo.dataByteSize = fread(fid, 1, "uint32");

% Get height map size and data type
numberOfImageLayers = 3;
dataLength = imageInfo.width .* imageInfo.height .* numberOfImageLayers;
dataType = "uint8=>uint8";

% Read image data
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

function stringData = readStringData(fid, stringDataOffset)
% Read the string data section of the file

% Go the string data section
fseek(fid, stringDataOffset, "bof");

% Create header structure
stringData = struct;

% Variables in the stringData section are stored in two steps
% First, read the size of the next string data
% Second, read the string data based on the size obtained in step 1
% Note: each character in the string data variable is ended by a NULL byte,
% so the size of the string data needs to be doubled

% Read the size of the title variable
titleSize = fread(fid, 1, "uint32") * 2;

% Read and format the title variable
if titleSize > 0
    stringData.title = fread(fid, titleSize, "*char");
    stringData.title = string(stringData.title(1:2:end).');

else
    stringData.title = "";

end

% Read the size of the lens name variable
lensNameSize = fread(fid, 1, "uint32") * 2;

% Read and format the lens name variable
if lensNameSize > 0
    stringData.lensName = fread(fid, lensNameSize, "*char");
    stringData.lensName = string(stringData.lensName(1:2:end).');

else
    stringData.lensName = "";

end

end

function cleanUpTempDirectory(directoryPath)
% Delete temporary directory
rmdir(directoryPath, "s");

end
