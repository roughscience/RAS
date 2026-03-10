function S  = write(S, filename, options)
% write - Write data into a surface topography file
%
% Syntax
%
%     S.write(filename)
%
% Description
%
%     write writes a Surface instance into a topography file.
%
% Input arguments
%
%     S               Surface
%     filename        string
%
% Parameter name/value pairs   {default}
% 
%     fileFormat      string Data format for exported file. Choose from
%                     ["binary", "text"]. Only for .stl export {"binary"}
%     base            logical Add a base to the mesh
%                     before writing to .STL file. Only for .stl export
%                     {false}
%     baseThickness   double Thickness of the base.
%                     If baseThickness is 0, base height is the lowest
%                     height of the map.
%                     If baseThickness > 0, add baseThickness from the
%                     lowest height of the map.
%                     If baseThickness < 0, add baseThickness from the
%                     highest height of the map.
%                     Only for .stl export {0}
%
% Output
%
%     S               Surface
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
    filename string = S.File + ".sur"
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