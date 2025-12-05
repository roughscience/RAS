function R = write_rmf(R, filename)
% write_sur - Write data into a Digital Surf .sur file
%
% Syntax
%
%     write_sur(S, filename)
%
% Description
%
%     write_sur writes a Surface instance into a Digital Surf .sur file
%
% Input arguments
%
%     S        Surface instance (Surface)
%     filename string
%
% Parameter name/value pairs   {default}
% 
%     None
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
%     filename = "sandblasting.sur"
%     SurfaceIO.write_sur(S, filename);
%
% See also: Surface, write
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 29/03/2025

arguments
    R Reflectance
    filename string 
end

% % Create temporary Surface instance for unit conversion
% Swrite = S;
% 
% % Convert values from µm to mm for file writing
% Swrite.x0 = S.x0 ./ 1000;
% Swrite.y0 = S.y0 ./ 1000;
% Swrite.dx = S.dx ./ 1000;
% Swrite.dy = S.dy ./ 1000;
% Swrite.dz = S.dz ./ 1000;
% Swrite.Xunit = 'mm';
% Swrite.Yunit = 'mm';
% Swrite.Zunit = 'mm';
% Swrite.Z = S.Z ./ 1000;
% 
% % Convert file name string to char
% Swrite.File = char(S.File);

%% Core .sur file writing
% Get filename without extension
[~, File] = fileparts(char(filename));


%% Core .rmf file writing
% Open file to write
fid = fopen(filename, 'w');

objName = [File(1:min(128, length(File))) ...
    char(ones(1, 128 - length(File)) * 32)];
fwrite(fid, objName, 'char');

fwrite(fid, [R.Nx R.Ny], 'int64');
fwrite(fid, [R.x0 R.y0], 'double');
fwrite(fid, [R.dx R.dy R.dz], 'double');
fwrite(fid, [R.Stheta R.Sphi R.Vtheta R.Vphi], 'double');
fwrite(fid, R.D, 'int64');

xStepUnit = [char(sanitizeMu(R.Xunit)) ...
    char(ones(1, 16 - length(char(R.Xunit))) * 32)];
yStepUnit = [char(sanitizeMu(R.Yunit)) ...
    char(ones(1, 16 - length(char(R.Yunit))) * 32)];
zStepUnit = [char(sanitizeMu(R.Zunit)) ...
    char(ones(1, 16 - length(char(R.Zunit))) * 32)];
fwrite(fid, [xStepUnit, yStepUnit, zStepUnit], 'char');

% Write Z data
fwrite(fid, R.Z(:), 'double');

% Close file
fclose(fid);

end

%% Helper function
function str = sanitizeMu(str)
% Convert char "µm" to char "um"

str = strrep(str, 'µm', 'um');

end