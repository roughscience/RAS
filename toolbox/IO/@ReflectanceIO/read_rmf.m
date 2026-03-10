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
if ~fid
    error("Unable to open file " + filename + ".");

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

h.Stheta = fread(fid, 1, 'double');
h.Sphi = fread(fid, 1, 'double');
h.Vtheta = fread(fid, 1, 'double');
h.Vphi = fread(fid, 1, 'double');

h.D = fread(fid, 1, 'int64');

h.Xunit = deblank(convertMu(freadChar(fid, 16)));
h.Yunit = deblank(convertMu(freadChar(fid, 16)));
h.Zunit = deblank(convertMu(freadChar(fid, 16)));

Z = fread(fid, h.Ny .* h.Nx, 'double');
Z = reshape(Z, [h.Ny, h.Nx]);

% Create empty Reflectance instance
R = Reflectance();

% Fill Reflectance instance with header and data
[~, filename] = fileparts(filename);
R.File = string(filename);

R.Stheta = h.Stheta;
R.Sphi = h.Sphi;
R.Vtheta = h.Vtheta;
R.Vphi = h.Vphi;
R.spread = 2^R.D ./ 2^20;

R.Nx = h.Nx;
R.x0 = h.x0;
R.dx = h.dx;
R.Xunit = h.Xunit;
R.Ny = h.Ny;
R.y0 = h.y0;
R.dy = h.dy;
R.Yunit = h.Yunit;
R.dz = h.dz;
R.Z = Z;
R.Zunit = h.Zunit;
R.NMPpercent = 100 .* sum(isnan(R.Z), 'all') ./ (R.Ny .* R.Nx);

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
