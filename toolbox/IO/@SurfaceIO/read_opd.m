function [S, h] = read_opd(filename, options)
% read_opd - Read data from a Bruker .opd file
%
% Syntax
%
%     [S, h] = SurfaceIO.read_opd(filename, options)
%
% Description
%
%     read_opd reads a topography file from a Bruker .opd file 
%     and imports data into a Surface instance.
%
% Input arguments
%
%     filename                 string
%
% Parameter name/value pairs   {default}
% 
%     nonMeasuredPointValue    double   {NaN}
%     wavelengthScaling        logical  {true}
%  
% Output
%
%     S                        Surface
%     h                        structure
%
% Example 1
%
%     % Read a Bruker .opd file
%     filename = "sandblasting.opd";
%     S = SurfaceIO.read_opd(filename);
%
% See also: Surface, read
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 26/05/2026

arguments
    filename (1,1) string {mustBeFile}
    options.nonMeasuredPointValue (1,1) double = NaN;
    options.wavelengthScaling (1,1) logical = true;

end

% Define useful values
DATA_BLOCK_SIZE = 24;
MULT = 1;
defaultBadValue = 1E38;

% Open file in binary reading mode
fid = fopen(filename, "rb", "ieee-le");

% Check if file is opened
if fid == -1
    % Raise error if file is not opened
    error("RAS:File:FileCannotBeOpened", ...
          "Unable to open file " + filename + ".");

end

% Read file signature
h.signature = fread(fid, 2, "char");

% Create an OPDBlock instance
block = OPDBlock(fid);

% Read the first block, i.e., the Directory block
directoryBlock = block.readHeader();

% If the Directory block is not found, the file does not match to
% the .opd file structure and cannot be read
if ~strcmp(directoryBlock.name, "Directory")
    % Raise error
    error("RAS:File:CannotReadDirectoryBlock", ...
          "The Directory block cannot be read in the .opd file.");

end

% Define number of blocks inside the Directory block
nBlocks = directoryBlock.length ./ DATA_BLOCK_SIZE;

% Initialize a cell array to store OPDBlocks instance
blockCollection = cell(nBlocks, 1);

% Read header for each OPDBlock instance
for ii = 1:nBlocks - 1
    blockCollection{ii} = block.readHeader();

end

% Loop through OPDBlock instances
for ii = 1:nBlocks - 1
    % Get the current OPDBlock instance
    block = blockCollection{ii};

    % If OPDBlock length is not positive, the OPDBlock is empty, so skip
    % the current OPDBlock
    if ~(block.length > 0)
        continue;

    end

    % Read data for the current OPDBlock instance
    block = block.readData();

    % If the OPDBlock is for an array
    if block.mapFlag
        Z = block.data;

        % Define default bad value for this array depending on data type
        % 
        if block.memorySize == 2
            defaultBadValue = 32766;

        end

        % Create a mask identifying measured points in the data array
        idxGoodValues = Z < defaultBadValue;

        % Replace non-measured points by NaN
        Z(~idxGoodValues) = options.nonMeasuredPointValue;

        % Flip array upside down
        Z = flipud(Z);

    % If the OPDBlock is for a scalar value
    else
        % Store values in the header output argument h
        if ~isempty(block.data)
            % Format variable name for compatibility
            variableName = matlab.lang.makeValidName(block.name);

            % Store variable into the header output argument h
            h.(variableName) = block.data;

        end
        
    end

end

% Close file to read
fclose(fid);

% Compute array scaling factor
if options.wavelengthScaling
    scalingFactor = h.Wavelength ./ MULT;

else
    scalingFactor = 1 ./ MULT;

end

% Check if the height map Z has been assigned
if ~exist("Z", "var")
    % Raise error if the height map Z has not been assigned
    error("RAS:File:NoHeightLayer", ...
          "The file could not read a height layer");

end

% Apply scaling factor on measured points
Z = Z .* scalingFactor;

% Get data array size
arraySize = size(Z);

% Convert pixel size (i.e., lateral resolution) to µm
h.Pixel_size = h.Pixel_size .* 1E3;

% Create Surface instance
S = Surface();

% Fill Surface instance with header and data
[~, filename] = fileparts(filename);
S.File = filename;
S.Nx = arraySize(2);
S.x0 = 0;
S.dx = h.Pixel_size;
S.xUnit = "µm";
S.Ny = arraySize(1);
S.y0 = 0;
S.dy = h.Aspect * h.Pixel_size;
S.yUnit = "µm";
S.Z = 1E-3 .* Z;
S.dz = (max(S.Z, [], "all", "omitnan") ...
        - min(S.Z, [], "all", "omitnan")) ...
        ./ 16000;
S.zUnit = "µm";
