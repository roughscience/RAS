function [S, h, I] = read_plux(filename)
% read_plux - Read data from a Sensofar .plux file
%
% Syntax
%
%     [S, h, I] = SurfaceIO.read_plux(filename)
%
% Description
%
%     read_plux reads a topography file from a Sensofar .plux file 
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
%     I                 uint8 array (M x N) if gray or (M x N x 3) if rgb
%
% Example 1
%
%     % Read a Sensofar .plux file
%     filename = "sandblasting.plux";
%     S = SurfaceIO.read_plux(filename);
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

% Define constant values
METADATA_FILENAME = "index.xml";
TOPOGRAPHY_FILENAME = "LAYER_0.raw";
IMAGE_FILENAME = "LAYER_0.stack.raw";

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

% Store metadata from tree
h = tree;

% Get info stored in metadata name-value fields
info = tree.INFO;
fields = string(fieldnames(info));
fields = fields(contains(fields, "ITEM"));

% Format name-value fields and add it to metadata header
for field = fields.'
    variableName = info.(field).NAME;
    variableName = matlab.lang.makeValidName(variableName);
    value = info.(field).VALUE;
    h.(variableName) = value;

end

% Get the dimensions of maps
Nx = tree.GENERAL.IMAGE_SIZE_X;
Ny = tree.GENERAL.IMAGE_SIZE_Y;

% Get the lateral resolution of maps
dx = tree.GENERAL.FOV_X;
dy = tree.GENERAL.FOV_Y;

% Get the filename of the file containing the height map
idx = find(contains(filenames, TOPOGRAPHY_FILENAME), 1);
if isempty(idx)
    % Raise error if no internal file name matches
    error("RAS:File:MissingFileInArchive", ...
           " File """ + TOPOGRAPHY_FILENAME + ...
           """ not found in the archive " + filename + ".");

end
dataFile = filenames(idx);

% Open height map file to read
fid = fopen(dataFile, "rb");

% Check if file is opened
if fid == -1
    % Raise error if file is not opened
    error("RAS:File:FileCannotBeOpened", ...
          "Unable to open file " + filename + ".");

end

% Determine data length for array reading
dataLength = Nx .* Ny;

% Read height map data
Z = fread(fid, dataLength, "float");

% Reshape height map data
Z = reshape(Z, Nx, Ny);
Z = rot90(Z);
Z = flipud(Z);
Z = Z + tree.LAYER_0.POSITION_Z;

% Close height map file
fclose(fid);

if nargout >= 3
    % Get the filename of the file containing the image map
    idx = find(contains(filenames, IMAGE_FILENAME), 1);
    if isempty(idx)
        % Raise error if no internal file name matches
        error("RAS:File:MissingFileInArchive", ...
              " File """ + IMAGE_FILENAME + ...
              """ not found in the archive " + filename + ".");

    end
    dataFile = filenames(idx);

    % Open image file to read
    fid = fopen(dataFile, "rb");

    % Check if file is opened
    if fid == -1
        % Raise error if file is not opened
        error("RAS:File:FileCannotBeOpened", ...
              "Unable to open file " + IMAGE_FILENAME + ".");

    end

    % Read image map
    nImageChannels = 3;
    I = fread(fid, dataLength .* nImageChannels, "uint8=>uint8");
    
    % Reshape data in C-order (contrary to MATLAB default F-order)
    n = Nx;
    m = Ny;
    p = nImageChannels;
    I = permute(reshape(I, p, n, m), [2,3,1]);
    
    % Rotate map to get the correct orientation
    I = fliplr(rot90(I, 3));
    
    % If all image channels share the same value, only keep the first
    % channel, i.e., a gray image
    if all(I(:,:,1) == I(:,:,2), "all") ...
            && all(I(:,:,1) == I(:,:,3), "all")
        I = I(:,:,1);
        
    end

    % Close image file
    fclose(fid);

end

% Create Surface instance
S = Surface();

% Fill Surface instance with header and data
[~, filename] = fileparts(filename);
S.File = filename;
S.Nx = Nx;
S.x0 = tree.LAYER_0.POSITION_X;
S.dx = dx;
S.xUnit = "µm";
S.Ny = Ny;
S.y0 = tree.LAYER_0.POSITION_Y - (S.Ny -  1) .* dy;
S.dy = dy;
S.yUnit = "µm";
S.Z = Z;
S.dz = 1E-7;
S.zUnit = "µm";

end

%% Helper function
function cleanUpTempDirectory(directoryPath)
    % Delete temporary directory
    rmdir(directoryPath, "s");

end
