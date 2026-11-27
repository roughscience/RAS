function [R, h] = read_rmf(filename)
% read_rmf - Read data from a RAS .rmf file
%
% Syntax
%
%     [R, h] = ReflectanceIO.read_rmf(filename)
%
% Description
%
%     read_rmf reads a topography file from a RAS .rmf file 
%     and imports data into a Reflectance instance.
%
% Input arguments
%
%     filename  string
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     R         Reflectance
%     h         structure
%
% Example 1
%
%     % Read a RAS .rmf file
%     filename = "sandblasting.rmf"
%     R = ReflectanceIO.read_rmf(filename);
%
% See also: Reflectance, read
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 04/12/2025

arguments
    filename string {mustBeFile}

end

%% Core .sur file reading
% Open file to read
fid = fopen(filename, "r");

% Check if file is opened
if fid == -1
    % Raise error if file is not opened
    error("RAS:File:FileCannotBeOpened", ...
        "Unable to open file " + filename + ".");

end

% Check if file is opened
if fid == -1
    % Raise error if file is not opened
    error("RAS:File:FileCannotBeOpened", ...
        "Unable to open file " + filename + ".");

end

% Create header structure
h = struct;

% Read bytes from file and store values into header structure
h.File = deblank(freadChar(fid, 128));

h.Nx = fread(fid, 1, 'int64');
h.Ny = fread(fid, 1, 'int64');

h.x0 = fread(fid, 1, 'double');
h.y0 = fread(fid, 1, 'double');

h.dx = fread(fid, 1, 'double');
h.dy = fread(fid, 1, 'double');
h.dz = fread(fid, 1, 'double');

h.STheta = fread(fid, 1, 'double');
h.SPhi = fread(fid, 1, 'double');
h.VTheta = fread(fid, 1, 'double');
h.VPhi = fread(fid, 1, 'double');

h.D = fread(fid, 1, 'int64');

h.xUnit = deblank(convertMu(freadChar(fid, 16)));
h.yUnit = deblank(convertMu(freadChar(fid, 16)));
h.zUnit = deblank(convertMu(freadChar(fid, 16)));

Z = fread(fid, h.Ny .* h.Nx, 'double');
Z = reshape(Z, [h.Ny, h.Nx]);

% Create empty Reflectance instance
R = Reflectance();

% Fill Reflectance instance with header and data
[~, filename] = fileparts(filename);
R.File = string(filename);

R.STheta = h.STheta;
R.SPhi = h.SPhi;
R.VTheta = h.VTheta;
R.VPhi = h.VPhi;
R.spread = 2^R.D ./ 2^20;

R.Nx = h.Nx;
R.x0 = h.x0;
R.dx = h.dx;
R.xUnit = h.xUnit;
R.Ny = h.Ny;
R.y0 = h.y0;
R.dy = h.dy;
R.yUnit = h.yUnit;
R.dz = h.dz;
R.Z = Z;
R.zUnit = h.zUnit;

end

%% Helper functions
function str = freadChar(fid, bytes)
% Read char array until first '\0'

str = char(fread(fid, bytes, 'char')');
tmp = strfind((str), (char(0)));

if ~isempty(tmp)
    str = str(1:tmp(1));
    
end

% Fix encoding
str = strrep(str, 'æ', 'µ');

end

function str = convertMu(str)
% Convert char "um" to char "µm"

str = strrep(str, 'um', 'µm');

end
