function SE = write_ssur(SE, filename)
% write_ssur - Write a Series into a Digital Surf .ssur or .sur file
%
% Syntax
%
%     SE = SeriesIO.write_ssur(SE, filename)
%
% Description
%
%     write writes a Series instance into a Digital Surf .ssur or
%     .sur file.
%
% Input arguments
%
%     SE        Series
%     filename  string
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     SE        Series
%
% Example 1
%
%     % Write a Series instance SE into a Digital Surf .sur file
%     S = Surface(512);
%     S.Z = rand(512);
%     SE = Series();
%     SE = SE.push(S);
%     filename = "sandblasting.sur";
%     SurfaceIO.write_sur(S, filename);
%
% See also: Series, write
%
% References: 
%
%     This file is a modified version of code written by Thierry Tison
%     (2018)
%
% Author: R. Guibert
% Date: 17/10/2025

arguments
    SE Series
    filename string

end

% Define constant values
MOUNTAINS_STUDIABLE_IMPORT_LIMIT = 32767;

%% Get info from Series instance
% Get number of studiables to write
nStudiables = SE.getStudiableNumber();

% Check if a Studiable instance is in the Series instance
if nStudiables < 1
    error("RAS:Series:Empty", ...
          "No Studiable instances in the Series instance.");

end

% Check if MountainsMap can import all studiables
if nStudiables > MOUNTAINS_STUDIABLE_IMPORT_LIMIT
    warning("RAS:File:TooManyStudiablesToWriteInMountainsSeriesFile", ...
            "Number of studiables to save into the series file: " ...
            + nStudiables ...
            + " studiables is too high. MountainsMap only reads the "...
            + "first " ...
            + MOUNTAINS_STUDIABLE_IMPORT_LIMIT ...
            + " studiables in the series.");

end

% Check if all the Studiable instances have the same class
if ~SE.isSameStudiableClass()
    error("RAS:Series:DifferentStudiableClass", ...
          "All the Studiable instances in the Series instance " ...
        + "must share the same class.");

end

% Check if all the Studiable instances have the same size
if ~SE.isSameStudiableSize()
    error("RAS:Series:DifferentStudiableSize", ...
          "All the Studiable instances in the Series instance " ...
        + "must share the same size.");

end

%% Open file for writing
fid = fopen(filename, "w");

% Check if file is opened
if fid == -1
    % Raise error if file is not opened
    error("RAS:File:FileCannotBeOpened", ...
          "Unable to open file " + filename + ".");

end

%% Core .sur file writing
% Get all Studiable instances from the Series instance
studiables = SE.walk();

for ii = 1:numel(studiables)
    % Write all Studiable instances into the Mountains Series file
    SWrite = convertUnits(studiables{ii});
    writeStudiablePart(fid, SWrite, nStudiables);

end

% Close file
fclose(fid);

end

%% Helper functions
function writeStudiablePart(fid, Swrite, nStudiables)
%% Write uncompressed binary Surf file.
% Prepare Z data
Zint = Swrite.Z' / Swrite.dz;
Zint = round(Zint(:));
ind = isnan(Zint);
zMin = min(Zint, [], "omitnan");
zMax = max(Zint, [], "omitnan");
Zint(ind) = zMin - 2;

% Convert file name string to char
File = char(Swrite.File);

% Write beginning of file header
signature = 'DIGITAL SURF';
fwrite(fid, signature, 'char');
format = 0;
objNum = nStudiables;
version = 1;
objType = 5;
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

% Write 128 bytes usable by the client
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

end

function SWrite = convertUnits(S)
% Convert the Studiable units from µm to mm

% Create temporary Surface instance for unit conversion
SWrite = S;

% Convert values from µm to mm for file writing
SWrite.x0 = S.x0 ./ 1000;
SWrite.y0 = S.y0 ./ 1000;
SWrite.dx = S.dx ./ 1000;
SWrite.dy = S.dy ./ 1000;
SWrite.dz = S.dz ./ 1000;
SWrite.xUnit = 'mm';
SWrite.yUnit = 'mm';
SWrite.zUnit = 'mm';
SWrite.Z = S.Z ./ 1000;

% Convert file name string to char
SWrite.File = char(S.File);
    
end
