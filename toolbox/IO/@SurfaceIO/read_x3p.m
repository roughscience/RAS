function [S, h] = read_x3p(filename)
% read_x3p - Read data from an OpenGPS .x3p file
%
% Syntax
%
%     [S, h] = SurfaceIO.read_x3p(filename)
%
% Description
%
%     read_x3p reads a topography file from an OpenGPS .x3p file 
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
%
% Example 1
%
%     % Read an OpenGPS .x3p file
%     filename = "sandblasting.x3p";
%     S = SurfaceIO.read_x3p(filename);
%
% See also: Surface, read
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 01/08/2026

arguments
    filename (1,1) string {mustBeFile}

end

% Define constant values
SCALING_FACTOR = 1E6; % From m to µm
METADATA_FILENAME = "main.xml";
TOPOGRAPHY_FILENAME = "data.bin";

% Get a unique temporary directory name
[~, tempID] = fileparts(tempname);
tempDirectory = fullfile(tempdir, "RAS_TEMP_" + tempID);

% Unzip file into the temporary directory
filenames = unzip(filename, tempDirectory);
filenames = string(filenames).';
cleanup = onCleanup(@() cleanUpTempDirectory(tempDirectory));

% Read and decode the .xml file
idx = find(contains(filenames, METADATA_FILENAME), 1);
if isempty(idx)
    % Raise error if no internal file name matches
    error("RAS:File:MissingFileInArchive", ...
          " File """ + METADATA_FILENAME + ...
          """ not found in the archive " + filename + ".");

end
metadataFile = filenames(idx);
tree = readstruct(metadataFile);

% Read surface metadata
h = tree.Record2;
h.Revision = tree.Record1.Revision;
h.FeatureType = tree.Record1.FeatureType;

% Check if feature type is compatible with a surface
if ~ismember(h.FeatureType, "SUR")
    error("RAS:FileReading:UnsupportedFeatureType", ...
          "The detected feature type of the .x3p file is not supported");

end

% Convert metadata dates to datetime
h.Date = datetime(h.Date, ...
    "InputFormat", 'yyyy-MM-dd''T''HH:mm:ss.SXXX', TimeZone="UTC");
h.CalibrationDate = datetime(h.CalibrationDate, ...
    "InputFormat", 'yyyy-MM-dd''T''HH:mm:ss.SXXX', TimeZone="UTC");

% Get information on the XYZ axes of the surface
XAxis = tree.Record1.Axes.CX;
YAxis = tree.Record1.Axes.CY;
ZAxis = tree.Record1.Axes.CZ;

% Get lateral resolutions
dx = XAxis.Increment .* SCALING_FACTOR;
dy = YAxis.Increment .* SCALING_FACTOR;

% Determine the data type to read the height map
dataArrayType = ZAxis.DataType;
dataTypeInput = ["I"; "L"; "F"; "D"];
dataTypeOutput = ["uint16"; "uint32"; "float"; "double"];
dataTypeDictionary = dictionary(dataTypeInput, dataTypeOutput);
dataArrayType = dataTypeDictionary(dataArrayType);

% Determine the height map dimensions
Nx = tree.Record3.MatrixDimension.SizeX;
Ny = tree.Record3.MatrixDimension.SizeY;
Nz = tree.Record3.MatrixDimension.SizeZ;

% Check the number of channels on the Z-axis
if Nz > 1
    error("RAS:FileReading:NumberOfChannelsTooHigh", ...
          "The .x3p file contains more than 1 channel for the height map");

end

% Get the filename of the file containing the height map
idx = find(contains(filenames, TOPOGRAPHY_FILENAME), 1);
if isempty(idx)
    % Raise error if no internal file name matches
    error("RAS:File:MissingFileInArchive", ...
          " File """ + TOPOGRAPHY_FILENAME + ...
          """ not found in the archive " + filename + ".");

end
dataFile = filenames(idx);

% Open file to read
fid = fopen(dataFile, "rb");

% Check if file is opened
if fid == -1
    % Raise error if file is not opened
    error("RAS:File:FileCannotBeOpened", ...
          "Unable to open file " + dataFilename + ".");

end

% Read height map data
Z = fread(fid, Nx .* Ny, dataArrayType);

% Reshape height map data
Z = reshape(Z, Nx, Ny);
Z = rot90(Z);
Z = flipud(Z);

% Scale height map data according to data type
if ismember(dataArrayType, ["uint16", "uint32"])
    % Scale integer-based height map
    Z = Z .* ZAxis.Increment .* SCALING_FACTOR;

else
    % Scale float-based height map
    Z = Z .* SCALING_FACTOR;

end

% Close file
fclose(fid);

% Create Surface instance
S = Surface();

% Fill Surface instance with header and data
[~, filename] = fileparts(filename);
S.File = filename;
S.Nx = Nx;
S.x0 = XAxis.Offset .* SCALING_FACTOR;
S.dx = dx;
S.xUnit = "µm";
S.Ny = Ny;
S.y0 = YAxis.Offset .* SCALING_FACTOR;
S.dy = dy;
S.yUnit = "µm";
S.Z = Z;
S.dz = 1E-6;
S.zUnit = "µm";

end

%% Helper function
function cleanUpTempDirectory(directoryPath)
    % Delete temporary directory
    rmdir(directoryPath, "s");

end
