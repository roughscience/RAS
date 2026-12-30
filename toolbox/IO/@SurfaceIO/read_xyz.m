function [S, h] = read_xyz(filename)
% read_xyz - Read data from a generic .xyz file
%
% Syntax
%
%     [S, h] = SurfaceIO.read_xyz(filename)
%
% Description
%
%     read_xyz reads a topography file from a generic .xyz file 
%     and imports data into a Surface instance. The values inside
%     the .xyz file are assumed to be in meters (m).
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
%
% Example 1
%
%     % Read a generic .xyz file
%     filename = "sandblasting.xyz";
%     S = SurfaceIO.read_xyz(filename);
%
% See also: Surface, read
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 02/08/2026

arguments
    filename (1,1) string {mustBeFile}

end

% Define constant value
SCALING_FACTOR = 1E6; % From m to µm

% Create header structure
h = struct;

% Fill metadata
h.readingUnit = "m";
h.conversionUnit = "µm";
h.scalingFactorX = SCALING_FACTOR;
h.scalingFactorY = SCALING_FACTOR;
h.scalingFactorZ = SCALING_FACTOR;

% Open height map file to read
fid = fopen(filename);

% Check if file is opened
if fid == -1
    % Raise error if file is not opened
    error("RAS:File:FileCannotBeOpened", ...
          "Unable to open file " + filename + ".");

end

% Read XYZ axes values
data = textscan(fid, "%f %f %f", collectOutput = true);
data = data{1};

% Close file
fclose(fid);

% Get unique coordinates on X and Y axes
uniqueX = unique(data(:,1));
uniqueY = unique(data(:,2));

% Determine dimensions of the height map
Nx = numel(uniqueX);
Ny = numel(uniqueY);

% Check if the number of lines in the file matches the dimension of
% the height map
if size(data, 1) ~= Nx * Ny
    % Raise error if data dimensions do not match
    error("RAS:File:CorruptedFile", ...
          "The file " + filename + " is corrupted.");

end

% Find minimum and maximum values of XY-coordinates
maxUniqueX = max(uniqueX);
minUniqueX = min(uniqueX);
maxUniqueY = max(uniqueY);
minUniqueY = min(uniqueY);

% Determine lateral resolutions
dx = (maxUniqueX - minUniqueX) ./ (Nx - 1) .* SCALING_FACTOR;
dy = (maxUniqueY - minUniqueY) ./ (Ny - 1) .* SCALING_FACTOR;

% Reshape height map data
Z = data(:,3);
Z = reshape(Z, Nx, Ny);
Z = Z .* SCALING_FACTOR;
Z = flipud(rot90(Z));

% Create Surface instance
S = Surface();

% Fill Surface instance with data
[~, filename] = fileparts(filename);
S.File = filename;
S.Nx = Nx;
S.x0 = minUniqueX .* SCALING_FACTOR;
S.dx = dx;
S.xUnit = "µm";
S.Ny = Ny;
S.y0 = - maxUniqueY .* SCALING_FACTOR;
S.dy = dy;
S.yUnit = "µm";
S.Z = Z;
S.dz = 1E-6;
S.zUnit = "µm";
