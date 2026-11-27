function [S, h, I] = read_plu(filename)
% read_plu - Read data from a Sensofar .plu file
%
% Syntax
%
%     [S, h, I] = SurfaceIO.read_plu(filename)
%
% Description
%
%     read_plu reads a topography file from a Sensofar .plu file 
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
%     % Read a Sensofar .plu file
%     filename = "sandblasting.plu";
%     S = SurfaceIO.read_plu(filename);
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
NON_MEASURED_VALUE = 1000001;
DATE_SIZE = 128;
COMMENT_SIZE = 256;

% Open file
fid = fopen(filename, "rb", "ieee-le", "UTF-8");

% Check if file is opened
if fid == -1
    % Raise error if file is not opened
    error("RAS:File:FileCannotBeOpened", ...
        "Unable to open file " + filename + ".");

end

% Read date information and convert to datetime
h.date = fread(fid, [1, DATE_SIZE], "*char");
h.date = h.date(1:24);
h.date = datetime(h.date, "InputFormat", "eee MMM d HH:mm:ss yyyy");

% Skip comment section
fseek(fid, COMMENT_SIZE + 4, "cof");

% Read the calibration structure from file
h.calibration.yRes = fread(fid, 1, "uint32");
h.calibration.xRes = fread(fid, 1, "uint32");
h.calibration.nTall = fread(fid, 1, "uint32");
h.calibration.dyMultiplier = fread(fid, 1, "float");
h.calibration.mppx = fread(fid, 1, "float");
h.calibration.mppy = fread(fid, 1, "float");
h.calibration.x0 = fread(fid, 1, "float");
h.calibration.y0 = fread(fid, 1, "float");
h.calibration.mppTall = fread(fid, 1, "float");
h.calibration.z0 = fread(fid, 1, "float");

% Read the measurement configuration structure from file
h.measurementConfiguration.type = fread(fid, 1, "uint32");
h.measurementConfiguration.algorithm = fread(fid, 1, "uint32");
h.measurementConfiguration.method = fread(fid, 1, "uint32");
h.measurementConfiguration.objective = fread(fid, 1, "uint32");
h.measurementConfiguration.area = fread(fid, 1, "uint32");
h.measurementConfiguration.xResArea = fread(fid, 1, "uint32");
h.measurementConfiguration.yResArea = fread(fid, 1, "uint32");
h.measurementConfiguration.yRes = fread(fid, 1, "uint32");
h.measurementConfiguration.xRes = fread(fid, 1, "uint32");
h.measurementConfiguration.na = fread(fid, 1, "uint32");
h.measurementConfiguration.incrZ = fread(fid, 1, "double");
h.measurementConfiguration.range = fread(fid, 1, "float");
h.measurementConfiguration.nPlanes = fread(fid, 1, "uint32");
h.measurementConfiguration.tpcUmbralF = fread(fid, 1, "uint32");
h.measurementConfiguration.restore = fread(fid, 1, "int8");
h.measurementConfiguration.numLayers = fread(fid, 1, "int8");
h.measurementConfiguration.version = fread(fid, 1, "int8");
h.measurementConfiguration.config_hardware = fread(fid, 1, "int8");
h.measurementConfiguration.stackInNum = fread(fid, 1, "int8");

% Skip 3 reserved bytes
fseek(fid, 3, "cof");
h.measurementConfiguration.factorioDelmacio = fread(fid, 1, "uint32");

% Determine data length for array reading
dataLength = h.calibration.xRes .* h.calibration.yRes;

% Read height map
Z = fread(fid, dataLength, "float");
Z = reshape(Z, h.calibration.xRes, h.calibration.yRes);
Z = fliplr(rot90(Z, 3));
Z(Z == NON_MEASURED_VALUE) = NaN;

if nargout >= 3
    % Skip undefined bytes
    fseek(fid, 16, "cof");
    
    % Read image map
    nImageChannels = 3;
    I = fread(fid, dataLength .* nImageChannels, "uint8=>uint8");
    
    % Reshape data in C-order (contrary to MATLAB default F-order)
    n = h.calibration.xRes;
    m = h.calibration.yRes;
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
    
end

% Close file
fclose(fid);

% Create Surface instance
S = Surface();

% Fill Surface instance with header and data
[~, filename] = fileparts(filename);
S.File = filename;
S.Nx = h.calibration.xRes;
S.x0 = h.calibration.x0;
S.dx = h.calibration.mppx;
S.xUnit = "µm";
S.Ny = h.calibration.yRes;
S.y0 = h.calibration.y0 - (S.Ny -  1) .* h.calibration.mppy;
S.dy = h.calibration.mppy;
S.yUnit = "µm";
S.Z = Z;
S.dz = 1E-6;
S.zUnit = "µm";
