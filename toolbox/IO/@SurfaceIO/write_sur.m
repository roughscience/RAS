function S = write_sur(S, filename)
% write_sur - Write data into a Digital Surf .sur file
%
% Syntax
%
%     S = SurfaceIO.write_sur(S, filename)
%
% Description
%
%     write_sur writes a Surface instance into a Digital Surf .sur file.
%
% Input arguments
%
%     S         Surface
%     filename  string
%
% Parameter name/value pairs   {default}
% 
%     S         Surface
%
% Output
%
%     None
%
% Example 1
%
%     % Write a Surface instance S into a Digital Surf .sur file
%     S = Surface(512);
%     S.Z = rand(512);
%     filename = "sandblasting.sur";
%     SurfaceIO.write_sur(S, filename);
%
% See also: Surface, write
%
% References: 
%
%     This file is a modified version of code written by Thierry Tison
%     (2018)
%
% Author: R. Guibert
% Date: 29/03/2025

arguments
    S Surface
    filename string
    
end

% Create temporary Surface instance for unit conversion
Swrite = S;

% Convert values from µm to mm for file writing
Swrite.x0 = S.x0 ./ 1000;
Swrite.y0 = S.y0 ./ 1000;
Swrite.dx = S.dx ./ 1000;
Swrite.dy = S.dy ./ 1000;
Swrite.dz = S.dz ./ 1000;
Swrite.xUnit = 'mm';
Swrite.yUnit = 'mm';
Swrite.zUnit = 'mm';
Swrite.Z = S.Z ./ 1000;

% Convert file name string to char
Swrite.File = char(S.File);

%% Core .sur file writing
% Get filename without extension
[~, File] = fileparts(char(filename));

%% Write uncompressed binary Surf file
% Prepare Z data
Zint = Swrite.Z' / Swrite.dz;
Zint = round(Zint(:));
ind = isnan(Zint);
zMin = min(Zint, [], "omitnan");
zMax = max(Zint, [], "omitnan");
Zint(ind) = zMin - 2;

% Write beginning of file header
fid = fopen(filename, 'w');

% Check if file is opened
if fid == -1
    % Raise error if file is not opened
    error("RAS:File:FileCannotBeOpened", ...
          "Unable to open file " + filename + ".");

end

signature = 'DIGITAL SURF';
fwrite(fid, signature, 'char');
format = 0;
objNum = 1;
version = 1;
objType = 2;
fwrite(fid, [format, objNum, version, objType], 'int16');
objName = [File(1:min(30, length(File))) ...
    char(ones(1, 30 - length(File)) * 32)];
operatorName = char(ones(1, 30) * 32);
fwrite(fid, [objName, operatorName], 'char');
pSize = 1;
acquisitionType = 0;
rangeType = 0;
specialPoints = 1;
typeHeights = 1;
fwrite(fid, [pSize, acquisitionType, rangeType, ...
    specialPoints,typeHeights], 'int16');
gaugeResolution = 0;
fwrite(fid, gaugeResolution, 'float32');
Wsize = char(ones(1, 4) * 32);
fwrite(fid, Wsize,'char');
pointsFmt = 32;
fwrite(fid, pointsFmt, 'int16');

% Write zMin, zMax, xPoints, yPoints, totalNumberOfPoints
fwrite(fid, [zMin, zMax, Swrite.Nx, Swrite.Ny, Swrite.Nx * Swrite.Ny], ...
    'int32');

% Write xSpacing, ySpacing, zSpacing
fwrite(fid, [Swrite.dx, Swrite.dy, Swrite.dz], 'float32');

% Write x, y, z name - x, y, z step units - x, y, z length units
% (same as step)
xName = ['X' char(ones(1, 15) * 32)];
yName = ['Y' char(ones(1, 15) * 32)];
zName = ['Z' char(ones(1, 15) * 32)];
xStepUnit = [char(Swrite.xUnit) ...
    char(ones(1, 16 - length(char(Swrite.xUnit))) * 32)];
yStepUnit = [char(Swrite.yUnit) ...
    char(ones(1, 16 - length(char(Swrite.yUnit))) * 32)];
zStepUnit = [char(Swrite.zUnit) ...
    char(ones(1, 16 - length(char(Swrite.zUnit))) * 32)];
fwrite(fid,[xName, yName, zName, xStepUnit, yStepUnit, zStepUnit, ...
   xStepUnit, yStepUnit, zStepUnit], 'char');
xyzUnitRatio = [1, 1, 1];
fwrite(fid, xyzUnitRatio, 'float32');

% Write imprint, inverted, leveled
fwrite(fid, [0, 0, 0], 'int16');

% Write obsolete blank
fwrite(fid, char(zeros(1,12)), 'char');

% Write time and date block
fwrite(fid,[0, 0, 0, 0, 0, 0, 0], 'int16');
fwrite(fid, 0, 'float32');

% Write obsolete 10 bytes for uncompressed data
fwrite(fid, char(ones(1, 10) * 32), 'char');

% Write comment and private size
fwrite(fid, [0, 0], 'int16');

% Write 128 bytes useable by the client
fwrite(fid, char(ones(1, 128) * 32), 'char');

% Write x, y, z offsets
fwrite(fid, [Swrite.x0, Swrite.y0, 0], 'float32');

% Write series block (not used)
fwrite(fid, [0, 0], 'float32');

% Write 2 times 13 char
fwrite(fid, char(ones(1, 13) * 32), 'char');
fwrite(fid, char(ones(1, 13) * 32), 'char');

% No comment or private area (size is 0)

% Write Z data
fwrite(fid, Zint, 'int32');

% Close file
fclose(fid);

end