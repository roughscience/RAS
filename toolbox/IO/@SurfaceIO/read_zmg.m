function [S, h, I, In] = read_zmg(filename)
% read_zmg - Read data from a KLA Zeta .zmg file
%
% Syntax
%
%     [S, h, I, In] = SurfaceIO.read_zmg(filename)
%
% Description
%
%     read_zmg reads a topography file from a KLA Zeta .zmg file 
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
%     In                double array (M x N) representing intensity map
%
% Example 1
%
%     % Read a KLA Zeta .zmg file
%     filename = "sandblasting.zmg";
%     S = SurfaceIO.read_zmg(filename);
%
% Example 2
%
%     % Read a KLA Zeta .zmg file (including image I)
%     filename = "sandblasting.zmg";
%     [S, h, I] = SurfaceIO.read_zmg(filename);
%
% Example 2
%
%     % Read a KLA Zeta .zmg file (including image I and intensity In)
%     filename = "sandblasting.zmg";
%     [S, h, I, In] = SurfaceIO.read_zmg(filename);
%
% See also: Surface, read
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 29/08/2026

arguments
    filename (1,1) string {mustBeFile}

end

% Define constant values
MAGIC = "Zeta-Instruments";
MAGIC_LENGTH = length(char(MAGIC));

% Open file
fid = fopen(filename, "rb", "ieee-le", "UTF-8");

% Check if file is opened
if fid == -1
    % Raise error if file is not opened
    error("RAS:File:FileCannotBeOpened", ...
        "Unable to open file " + filename + ".");

end

% Read magic code
h.Magic = string(fread(fid, [1, MAGIC_LENGTH], "*char"));

% Check if magic code is correct
if ~(h.Magic == MAGIC)
    error("RAS:FileReading:CorruptedFile", ...
          "The file magic code is incorrect. File is corrupted.");

end

% Skip 85 reserved bytes
fseek(fid, 85, "bof");

% Read number of points in X and Y axes
h.xRes = fread(fid, 1, "uint32");
h.yRes = fread(fid, 1, "uint32");

% Skip 4 reserved bytes
fseek(fid, 4, "cof");

% Read XYZ-resolutions
h.xStep = fread(fid, 1, "float");
h.yStep = fread(fid, 1, "float");
h.zStep = fread(fid, 1, "float");

% Skip 8 reserved bytes
fseek(fid, 8, "cof");
h.commentSize = fread(fid, 1, "uint32");

% Skip 84 reserved bytes
fseek(fid, 84, "cof");

% Skip comment section
fseek(fid, h.commentSize, "cof");

% Determine data length for array reading
dataLength = h.xRes .* h.yRes;

% Read height map
Z = fread(fid, dataLength, "int16");
Z = Z .* h.zStep;
Z = reshape(Z, h.xRes, h.yRes);
Z = rot90(Z);

if nargout >= 3
    % Skip undefined bytes
    fseek(fid, 4, "cof");
    
    % Read image map
    nImageChannels = 3;
    I = fread(fid, dataLength .* nImageChannels, "uint8=>uint8");
    
    % Reshape data in C-order (contrary to MATLAB default F-order)
    n = h.xRes;
    m = h.yRes;
    p = nImageChannels;
    I = permute(reshape(I, p, n, m), [2, 3, 1]);

    % Change color plane order from GRB to RGB
    % Switch color planes 1 and 2
    I = I(:,:,[2,1,3]);
    
    % Rotate map to get the correct orientation
    I = rot90(I, 1);
    
    % If all image channels share the same value, only keep the first
    % channel, i.e., a gray image
    if all(I(:,:,1) == I(:,:,2), "all") ...
            && all(I(:,:,1) == I(:,:,3), "all")
        I = I(:,:,1);
        
    end
    
end

if nargout >= 4
    % Skip undefined bytes
    fseek(fid, 4, "cof");

    % Read intensity map
    In = fread(fid, dataLength, "int16");
    In = In .* h.zStep;

    % Reshape data in C-order (contrary to MATLAB default F-order)
    In = reshape(In, h.xRes, h.yRes);
   
    % Rotate map to get the correct orientation
    In = rot90(In);
    
end

% Close file
fclose(fid);

% Create Surface instance
S = Surface();

% Fill Surface instance with header and data
[~, filename] = fileparts(filename);
S.File = filename;
S.Nx = h.xRes;
S.x0 = 0;
S.dx = h.xStep;
S.xUnit = "µm";
S.Ny = h.yRes;
S.y0 = 0;
S.dy = h.yStep;
S.yUnit = "µm";
S.Z = Z;
S.dz = h.zStep;
S.zUnit = "µm";
