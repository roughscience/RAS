function S = write(S, filename)
% write - Write data into a surface topography file
%
% Syntax
%
%     write(S, filename)
%
% Description
%
%     write writes a Surface instance into a topography file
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
%     SurfaceIO.write(S, filename);
%
% See also: Surface, write_sur
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 29/03/2025

arguments
    S Surface
    filename string 
end

% Determine file extension
nameSplit = strsplit(filename, '.');
extension = string(lower(nameSplit{end}));

% Select the suitable write method depending on detected file extension
switch extension
    case "sur"
        % Write data in a Digital Surf .sur file
        S = SurfaceIO.write_sur(S, filename);

    case "stl"
        % Write data in a .stl file
        S = SurfaceIO.write_stl(S, filename);

    otherwise
        % Raise error if used file format is not supported
        error("File format not supported for writing");

end