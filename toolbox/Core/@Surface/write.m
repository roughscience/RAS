function S  = write(S, filename, options)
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
%     S        Surface object (Surface)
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
%     S        Surface object (Surface)
%
% Example 1
%
%     % Write a Surface instance S into a Digital Surf .sur file
%     S = Surface(512);
%     S.Z = rand(512);
%     filename = "sandblasting.sur"
%     S.write(filename);
%
% See also: Surface, write_sur
arguments
    S Surface
    filename string = S.File + ".sur";
    options.fileFormat string {mustBeMember(options.fileFormat, ...
        ["binary", "text"])} = "binary"
    options.base logical = false
    options.baseThickness double {mustBeNumeric} = 0
end

% Write Surface instance into file
S = SurfaceIO.write(S, ...
                    filename, ...
                    fileFormat = options.fileFormat, ...
                    base = options.base, ...
                    baseThickness = options.baseThickness);