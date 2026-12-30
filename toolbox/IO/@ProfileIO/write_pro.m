function P = write_pro(P, filename)
% write_pro - Write data into a Digital Surf .pro file
%
% Syntax
%
%     P = ProfileIO.write_pro(P, filename)
%
% Description
%
%     write writes a Profile instance into a Digital Surf .pro file.
%
% Input arguments
%
%     P         Profile
%     filename  string
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     P         Profile
%
% Example 1
%
%     % Write a Profile instance P into a Digital Surf .pro file
%     P = Profile(512);
%     P.Z = rand(512,1);
%     filename = "skin.pro"
%     ProfileIO.write(P, filename);
%
% See also: Profile, write
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 29/03/2025

arguments
    P Profile
    filename string

end

% Create temporary Profile instance for unit conversion
Pwrite = P;

% Convert values from µm to mm for file writing
Pwrite.x0 = P.x0 ./ 1000;
Pwrite.dx = P.dx ./ 1000;
Pwrite.dz = P.dz ./ 1000;
Pwrite.xUnit = 'mm';
Pwrite.zUnit = 'mm';
Pwrite.Z = P.Z ./ 1000;

% Convert file name string to char
Pwrite.File = char(P.File);

%% Core .sur file writing
% Get filename without extension
[~, File] = fileparts(char(filename));

%% Write uncompressed binary Surf file.
% Prepare Z data
Zint = Pwrite.Z' / Pwrite.dz;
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
objType = 1;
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
fwrite(fid, [zMin, zMax, Pwrite.Nx, 1, Pwrite.Nx * 1], 'int32');

% Write xSpacing, ySpacing, zSpacing
fwrite(fid, [Pwrite.dx, 1E-3, Pwrite.dz], 'float32');

% Write x, y, z name - x, y, z step units - x, y, z length units
% (same as step)
xName = ['X' char(ones(1, 15) * 32)];
yName = ['Y' char(ones(1, 15) * 32)];
zName = ['Z' char(ones(1, 15) * 32)];
xStepUnit = [char(Pwrite.xUnit) ...
    char(ones(1, 16 - length(char(Pwrite.xUnit))) * 32)];

% Duplicate xStepUnit into yStepUnit for file compatibility
yStepUnit = [char(Pwrite.xUnit) ...
    char(ones(1, 16 - length(char(Pwrite.xUnit))) * 32)];
zStepUnit = [char(Pwrite.zUnit) ...
    char(ones(1, 16 - length(char(Pwrite.zUnit))) * 32)];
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

% Write 128 bytes usable by the client
fwrite(fid, char(ones(1, 128) * 32), 'char');

% Write x, y, z offsets
fwrite(fid, [Pwrite.x0, 0, 0], 'float32');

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
