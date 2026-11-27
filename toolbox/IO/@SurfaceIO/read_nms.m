function [S, h, In] = read_nms(filename)
% read_nms - Read data from a NanoFocus .nms file
%
% Syntax
%
%     [S, h, In] = SurfaceIO.read_nms(filename)
%
% Description
%
%     read_nms reads a topography file from a NanoFocus .nms file
%     and imports data into a Surface instance.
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
%     In                uint8 array (M x N) representing intensity map
%
% Example 1
%
%     % Read a NanoFocus .nms file
%     filename = "sandblasting.nms";
%     S = SurfaceIO.read_nms(filename);
%
% Example 2
%
%     % Read a NanoFocus .nms file (including intensity map In)
%     filename = "sandblasting.nms";
%     [S, h, In] = SurfaceIO.read_nms(filename);
%
% See also: Surface, read
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 27/11/2026

arguments
    filename (1,1) string {mustBeFile}

end

% Define constants
UNIT_SCALING_FACTOR = 1E-3; % From nm to µm
HEADER_SIZE = 3468;
OFFSET_EXTREMA_Z = 16;
OFFSET_DATETIME = 1076;
OFFSET_MAP_DIMENSIONS = 1368;
OFFSET_MAP_LATERAL_RESOLUTIONS = 1376;
OFFSET_MAP_POSITION = 1392;
OFFSET_HAS_LASER_MAP = 1416;
DATETIME_FORMAT = "yyyy-MM-dd'T'HH:mm";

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

% Read lower and upper boundary integer values
fseek(fid, 8, "bof");
h.lowestInteger = fread(fid, 1, 'int32');
h.highestInteger = fread(fid, 1, 'int32');

% Read lower and upper boundary height values
fseek(fid, OFFSET_EXTREMA_Z, "bof");
h.zMin = fread(fid, 1, "double");
h.zMax = fread(fid, 1, "double");

% Read and format date
fseek(fid, OFFSET_DATETIME, "bof");
h.DateTime = fread(fid, [1 16], "*char");
h.DateTime = datetime(h.DateTime, InputFormat = DATETIME_FORMAT);

% Read map dimensions
fseek(fid, OFFSET_MAP_DIMENSIONS, "bof");
h.Nx = fread(fid, 1, "uint32");
h.Ny = fread(fid, 1, "uint32");

% Read map lateral resolutions
fseek(fid, OFFSET_MAP_LATERAL_RESOLUTIONS, "bof");
h.dx = fread(fid, 1, "double");
h.dy = fread(fid, 1, "double");

% Scale map lateral resolutions to get the point-wise lateral resolutions
h.dx = h.Nx * h.dx ./ (h.Nx - 1);
h.dy = h.Ny * h.dy ./ (h.Ny - 1);

% Scale map lateral resolutions based on unit conversion
h.dx = h.dx .* UNIT_SCALING_FACTOR;
h.dy = h.dy .* UNIT_SCALING_FACTOR;

% Read map positions
fseek(fid, OFFSET_MAP_POSITION, "bof");
h.x0 = fread(fid, 1, "double");
h.y0 = fread(fid, 1, "double");

% Read variable indicating if an intensity map is contained in the file
fseek(fid, OFFSET_HAS_LASER_MAP, "bof");
h.hasLaserMap = fread(fid, 1, "uint32");

% Go to end of header
fseek(fid, HEADER_SIZE, "bof");

% Compute map data length
dataLength = h.Nx .* h.Ny;

% Read height map
Z = fread(fid, dataLength, "uint16");

% Reshape height map
Z = reshape(Z, h.Nx, h.Ny);

% Rotate map to get the correct orientation
Z = rot90(Z);

if ~h.hasLaserMap
    % Detect invalid points in height map based on height map
    % if there is no intensity map in the file
    nonMeasuredPointsMask = Z == 0;

end

% Scale height map
rangeScalingFactor = (h.zMax - h.zMin) ...
                     ./ (h.highestInteger - h.lowestInteger);
Z = rangeScalingFactor .* (Z - h.lowestInteger) + h.zMin;

if (nargout >= 3) && (~h.hasLaserMap)
    % Raise error if the file does not contain an intensity map
    error("RAS:File:NoLaserMapInFile", ...
        "The file " + filename + " has no intensity map.");

end

if h.hasLaserMap
    % Read image map
    In = fread(fid, dataLength, "*uint8");

    % Reshape height map
    In = reshape(In, h.Nx, h.Ny);

    % Rotate map to get the correct orientation
    In = rot90(In);

    % Detect invalid points in height map based on intensity map
    nonMeasuredPointsMask = In == 0;

end

% Replace invalid points to non-measured points (NaN) in height map
Z(nonMeasuredPointsMask) = NaN;

% Close file
fclose(fid);

% Create Surface instance
S = Surface();

% Fill Surface instance with header and data
[~, filename] = fileparts(filename);
S.File = filename;
S.Nx = h.Nx;
S.x0 = h.x0;
S.dx = h.dx;
S.xUnit = "µm";
S.Ny = h.Ny;
S.y0 = h.y0;
S.dy = h.dy;
S.yUnit = "µm";
S.Z = Z;
S.dz = (h.zMax - h.zMin) ./ (h.highestInteger - h.lowestInteger);
S.zUnit = "µm";
