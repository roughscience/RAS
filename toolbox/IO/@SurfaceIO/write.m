function S = write(S, filename, options)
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
%     fileFormat      String from ["binary", "text"]. Only for .stl export.
%     base            Logical (default = false). Only for .stl export.
%     baseThickness   Double (Default = 0). Only for .stl export.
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
    options.fileFormat string {mustBeMember(options.fileFormat, ...
        ["binary", "text"])} = "binary"
    options.base logical = false
    options.baseThickness double {mustBeNumeric} = 0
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
        S = SurfaceIO.write_stl(S, ...
                                filename, ...
                                fileFormat = options.fileFormat, ...
                                base = options.base, ...
                                baseThickness = options.baseThickness);

    otherwise
        % Raise error if used file format is not supported
        error("File format not supported for writing");

end