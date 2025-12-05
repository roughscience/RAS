function R = write(R, filename)
% write - Write data into a surface topography file
%
% Syntax
%
%     write(R, filename)
%
% Description
%
%     write writes a Surface instance into a topography file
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
        % Raise error if used file format is not supported
        error("File format not supported for writing");

end