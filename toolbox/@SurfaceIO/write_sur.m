function write_sur(SIO, S, filename)

arguments
    SIO SurfaceIO
    S Surface
    filename string 
end

% Convert values from µm to mm for file writing
S.dx = S.dx ./ 1000;
S.dy = S.dy ./ 1000;
S.dz = S.dz ./ 1000;
S.Xunit = 'mm';
S.Yunit = 'mm';
S.Zunit = 'mm';
% Convert file name string to char
S.File = char(S.File);

%% Core .sur file writing

[~, File] = fileparts(char(filename));

% Write uncompressed binary Surf file.
Zint = S.Z' / S.dz;
Zint = round(Zint(:));
ind = isnan(Zint);
zMin = min(Zint);
zMax = max(Zint);
Zint(ind) = zMin - 2;
fid = fopen(filename, 'w');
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
% zMin,zMax,xPoints,yPoints,totalNumberOfPoints
fwrite(fid, [zMin, zMax, S.Nx, S.Ny, S.Nx * S.Ny], 'int32');
% xSpacing, ySpacing, zSpacing
fwrite(fid, [S.dx, S.dy, S.dz], 'float32');
% x,y,z name - x,y,z step units - x,y,z length units (same as step)
xName = ['X' char(ones(1, 15) * 32)];
yName = ['Y' char(ones(1, 15) * 32)];
zName = ['Z' char(ones(1, 15) * 32)];
xStepUnit = [S.Xunit char(ones(1, 16 - length(S.Xunit)) * 32)];
yStepUnit = [S.Yunit char(ones(1, 16 - length(S.Yunit)) * 32)];
zStepUnit = [S.Zunit char(ones(1, 16 - length(S.Zunit)) * 32)];
fwrite(fid,[xName, yName, zName, xStepUnit, yStepUnit, zStepUnit, ...
   xStepUnit, yStepUnit, zStepUnit], 'char');
xyzUnitRatio = [1, 1, 1];
fwrite(fid, xyzUnitRatio, 'float32');
% imprint, inverted, levelled
fwrite(fid, [0, 0, 0], 'int16');
% obsolete blank
fwrite(fid, char(zeros(1,12)), 'char');
% Time and date block
fwrite(fid,[0, 0, 0, 0, 0, 0, 0], 'int16');
fwrite(fid, 0, 'float32');
% obsolete 10 bytes for uncompressed data
fwrite(fid, char(ones(1, 10) * 32), 'char');
% comment and private size
fwrite(fid, [0, 0], 'int16');
% 128 bytes useable by the client.
fwrite(fid, char(ones(1, 128) * 32), 'char');
% x,y,z offsets
fwrite(fid, [S.x0, S.y0, 0], 'float32');
% series block (not used)
fwrite(fid, [0, 0], 'float32');
% 2 times 13 char
fwrite(fid, char(ones(1, 13) * 32), 'char');
fwrite(fid, char(ones(1, 13) * 32), 'char');
% No comment or private area (size is 0)
% DATA AREA
fwrite(fid, Zint, 'int32');
%
fclose(fid);

end