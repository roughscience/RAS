function R = write(R, filename)
% write - Write data into a surface topography file
%
% Syntax
%
%     R = ReflectanceIO.write(R, filename)
%
% Description
%
%     write writes a Surface instance into a topography file.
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
%     ReflectanceIO.write(R, filename);
%
% See also: Reflectance, write_rmf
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

% Determine file extension
nameSplit = strsplit(filename, '.');
extension = string(lower(nameSplit{end}));

% Select the suitable write method depending on detected file extension
switch extension
    case "rmf"
        % Write data in a RAS .rmf file
        R = ReflectanceIO.write_rmf(R, filename);

    otherwise
        % Raise error if export file format is not supported
        error("RAS:FileWriting:UnsupportedFormat", ...
              "File format not supported for writing");

end
