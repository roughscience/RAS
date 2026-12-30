function [S, h] = read_tmd(filename)
% read_tmd - Read data from a TrueMap .tmd file
%
% Syntax
%
%     [S, h] = SurfaceIO.read_tmd(filename)
%
% Description
%
%     read_tmd reads a topography file from a TrueMap .tmd file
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
%     % Read a TrueMap .tmd file
%     filename = "sandblasting.tmd";
%     S = SurfaceIO.read_tmd(filename);
%
% See also: Surface, read
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 18/10/2026

arguments
    filename (1,1) string {mustBeFile}

end

% Define constant values
SCALING_FACTOR = 1E3; % From mm to µm
MAGIC = "Binary TrueMap Data File v2.0";
LINE_TERMINATION = "\r\n\x00";
COMMENT_SIZE = 24;

% Open height map file to read
fid = fopen(filename);

% Check if file is opened
if fid == -1
    % Raise error if file is not opened
    error("RAS:File:FileCannotBeOpened", ...
        "Unable to open file " + filename + ".");

end

% Create header structure
h = struct;

% Read and format MAGIC code
h.MAGIC = fread(fid, 32, "*char");
h.MAGIC = string(h.MAGIC.');
h.MAGIC = regexprep(h.MAGIC, LINE_TERMINATION, "");

% Check if MAGIC code is correct
if ~(h.MAGIC == MAGIC)
    error("RAS:FileReading:CorruptedFile", ...
          "The file magic code is incorrect. File is corrupted.");

end

% Read metadata
h.comment = fread(fid, [1 COMMENT_SIZE], "*char");
h.comment = deblank(string(h.comment));
h.width = fread(fid, 1, "uint32");
h.height = fread(fid, 1, "uint32");
h.xLength = fread(fid, 1, "float") .* SCALING_FACTOR;
h.yLength = fread(fid, 1, "float") .* SCALING_FACTOR;
h.xOffset = fread(fid, 1, "float") .* SCALING_FACTOR;
h.yOffset = fread(fid, 1, "float") .* SCALING_FACTOR;

% Read height map
Z = fread(fid, "float");
Z = Z .* SCALING_FACTOR;

% Reshape data in C-order (contrary to MATLAB default F-order)
Z = reshape(Z, h.width, h.height);

% Rotate map to get the correct orientation
Z = rot90(Z, -1);
Z = fliplr(Z);

% Close file
fclose(fid);

% Create Surface instance
S = Surface();

% Fill Surface instance with data
[~, filename] = fileparts(filename);
S.File = filename;
S.Nx = h.width;
S.x0 = h.xOffset;
S.dx = h.xLength ./ (S.Nx - 1);
S.xUnit = "µm";
S.Ny = h.height;
S.y0 = h.yOffset - h.yLength;
S.dy = h.yLength ./ (S.Ny - 1);
S.yUnit = "µm";
S.Z = Z;
S.dz = 1E-5;
S.zUnit = "µm";
