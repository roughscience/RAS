function R = write_rmf(R, filename)
% write_rmf - Write data into a reflectance map file
%
% Syntax
%
%     write_sur(S, filename)
%
% Description
%
%     write_rmf writes a Reflectance instance into a RAS .rmf file
%
% Input arguments
%
%     R        Reflectance instance (Reflectance)
%     filename string
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     R        Reflectance instance (Reflectance)
%
% Example 1
%
%     % Write a Reflectance instance R into a RAS .rmf file
%     R = Reflectance(512);
%     R.Z = rand(512);
%     filename = "sandblasting.rmf"
%     ReflectanceIO.write_rmf(R, filename);
%
% See also: Reflectance, write
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 04/12/2025

arguments
    R Reflectance
    filename string 
end

%% Core .rmf file writing
% Get filename without extension
[~, File] = fileparts(char(filename));

% Open file to write
fid = fopen(filename, 'w');

% Write Reflectance instance properties into file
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