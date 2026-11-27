function [S, h] = read(filename)
% read - Read data from a studiable file
%
% Syntax
%
%     [S, h] = read(filename)
%
% Description
%
%     read reads a studiable file and imports data into a suitable
%     instance.
%
% Input arguments
%
%     filename   string
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     S          Studiable with suitable class
%
% Example 1
%
%     % Read a Digital Surf .sur file
%     filename = "sandblasting.sur"
%     S = AutoStudiableIO.read(filename);
%
% See also: AutoStudiableIO
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 29/04/2025

arguments
    filename string {mustBeFile}
    
end

% Determine file extension
nameSplit = strsplit(filename, '.');
extension = string(lower(nameSplit{end}));

% Select the suitable read method depending on detected file extension
switch extension
    % Read surface
    case {"sur"; "dat"; "al3d"; "nms"; "opd"; "os3d"; "plu"; "plux"; ...
          "sdf"; "xyz"; "x3p"; "vk3"; "vk4"; "vk6"; "vk7"; "tmd"; "zmg"}
        [S, h] = SurfaceIO.read(filename);

    % Read profile
    case "pro"
        [S, h] = ProfileIO.read(filename);

    % Read reflectance map
    case "rmf"
        [S, h] = ReflectanceIO.read(filename);

    otherwise
        % Raise error if file format is not supported
        error("File format not supported for reading");

end