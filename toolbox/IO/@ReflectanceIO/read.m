function [R, h] = read(filename)
% read - Read data from a reflectance map file
%
% Syntax
%
%     [R, h] = read(RIO, filename)
%
% Description
%
%     read reads a reflectance map file and imports data into a Reflectance
%     instance
%
% Input arguments
%
%     RIO      ReflectanceIO instance (ReflectanceIO)
%     filename string
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     R      Reflectance instance (Reflectance)
%     h      Structure
%
% Example 1
%
%     % Read a RAS .rmf file
%     filename = "steel_roll.rmf"
%     R = ReflectanceIO.read(filename);
%
%
% See also: Reflectance, read_rmf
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

% Determine file extension
nameSplit = strsplit(filename, '.');
extension = string(lower(nameSplit{end}));

% Select the suitable read method depending on detected file extension
switch extension
    case "rmf"
        % Read RAS .rmf file
        [R, h] = ReflectanceIO.read_rmf(filename);

    otherwise
        % Raise error if used file format is not supported
        error("File format not supported for reading");

end