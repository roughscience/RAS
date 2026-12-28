function R = write_rmf(R, filename)
% write_rmf - Write data into a reflectance map file
%
% Syntax
%
%     R = ReflectanceIO.write_rmf(R, filename)
%
% Description
%
%     write_rmf writes a Reflectance instance into a RAS .rmf file.
%
% Input arguments
%
%     R         Reflectance
%     filename  string
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     R         Reflectance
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
fid = fopen(filename, "w");

% Check if file is opened
if fid == -1
    % Raise error if file is not opened
    error("RAS:File:FileCannotBeOpened", ...
          "Unable to open file " + filename + ".");

end

% Write Reflectance instance properties into file
objName = [File(1:min(128, length(File))) ...
    char(ones(1, 128 - length(File)) * 32)];
fwrite(fid, objName, "char");

fwrite(fid, [R.Nx R.Ny], "int64");
fwrite(fid, [R.x0 R.y0], "double");
fwrite(fid, [R.dx R.dy R.dz], "double");
fwrite(fid, [R.STheta R.SPhi R.VTheta R.VPhi], "double");
fwrite(fid, R.D, "int64");

xStepUnit = [char(sanitizeMu(R.xUnit)) ...
    char(ones(1, 16 - length(char(R.xUnit))) * 32)];
yStepUnit = [char(sanitizeMu(R.yUnit)) ...
    char(ones(1, 16 - length(char(R.yUnit))) * 32)];
zStepUnit = [char(sanitizeMu(R.zUnit)) ...
    char(ones(1, 16 - length(char(R.zUnit))) * 32)];
fwrite(fid, [xStepUnit, yStepUnit, zStepUnit], "char");

% Write Z data
fwrite(fid, R.Z(:), "double");

% Close file
fclose(fid);

end

%% Helper function
function str = sanitizeMu(str)
% Convert char "µm" to char "um"

str = strrep(str, "µm", "um");

end