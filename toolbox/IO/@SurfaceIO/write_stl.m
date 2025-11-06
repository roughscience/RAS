function S = write_stl(S, filename, fileformat)
% write_stl - Write data into a .stl file
%
% Syntax
%
%     write_stl(S, filename, fileformat)
%
% Description
%
%     write writes a Surface instance into a Digital Surf .sur file
%
% Input arguments
%
%     S          Surface instance (Surface)
%     filename   String
%     fileformat String from ["binary", "text"]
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
%     % Write a Surface instance S into a binary .stl file
%     S = Surface(512);
%     S.Z = rand(512);
%     filename = "sandblasting.stl"
%     SurfaceIO.write_stl(S, filename);
%
% Example 2
%
%     % Write a Surface instance S into a text .stl file
%     S = Surface(512);
%     S.Z = rand(512);
%     filename = "sandblasting.stl"
%     SurfaceIO.write_stl(S, filename, "text);
%
% See also: Surface, write
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 06/11/2025

arguments
    S Surface
    filename string
    fileformat string {mustBeMember(fileformat, ...
        ["binary", "text"])} = "binary"
end

%% Write STL file
% Check if Studiable instance contains non-measured points
if ~(sum(isnan(S.Z), 'all') == 0)
    error("Studiable contains non-measured points " + ...
        "and cannot be saved into a .stl file.");
end

% Define a grid for rows and columns of the studiable
[X, Y] = meshgrid((1:S.Nx) .* (S.dx ./ 1000), (1:S.Ny) .* (S.dy ./ 1000));

% Flip data to match .stl file specifications
S.Z = flipud(S.Z);

% Create a mesh with triangles
[F, V] = surf2patch(X, Y, S.Z ./ 1000, 'triangles');

% Write mesh into a .stl file
stlwrite(triangulation(F, V), filename, fileformat);

end