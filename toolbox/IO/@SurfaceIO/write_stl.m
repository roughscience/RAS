function S = write_stl(S, filename, options)
% write_stl - Write data into a .stl mesh file
%
% Syntax
%
%     S = SurfaceIO.write_stl(S, filename)
%
% Description
%
%     write_stl writes a Surface instance into a .stl mesh file.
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
%     % Write a Surface instance S into a binary .stl file
%     S = Surface(512);
%     S.Z = rand(512);
%     filename = "sandblasting.stl";
%     SurfaceIO.write_stl(S, filename);
%
% Example 2
%
%     % Write a Surface instance S into a text .stl file
%     S = Surface(512);
%     S.Z = rand(512);
%     filename = "sandblasting.stl";
%     SurfaceIO.write_stl(S, filename, fileFormat = "text");
%
% See also: Surface, write
%
% References: 
%
%     This file is a modified version of code written by Sven Holcombe
%     (2014)
%     Copyright (c) 2014, Sven
%
%     See also the following link:
%     Sven (2026). surf2solid - make a solid volume from a surface for
%     3D printing
%     (https://fr.mathworks.com/matlabcentral/fileexchange/42876-surf2solid-make-a-solid-volume-from-a-surface-for-3d-printing),
%     MATLAB Central File Exchange
%
%     See the "write_stl_license.md" file for license notice
%
% Author: R. Guibert
% Date: 06/11/2025

arguments
    S Surface
    filename string
    options.fileFormat string {mustBeMember(options.fileFormat, ...
        ["binary", "text"])} = "binary"
    options.base logical = false
    options.baseThickness double {mustBeNumeric} = 0

end

%% Write STL file
% Check if Studiable instance contains non-measured points
if ~(sum(isnan(S.Z), 'all') == 0)
    error("Studiable contains non-measured points " + ...
        "and cannot be saved into a .stl file.");
end

% Define a grid for rows and columns of the studiable
[X, Y] = meshgrid((1:S.Nx) .* (S.dx ./ 1000), ...
                  (1:S.Ny) .* (S.dy ./ 1000));

% Flip data to match .stl file specifications
S.Z = flipud(S.Z);
S.Z = S.Z / 1000; % From um to mm

% Create faces and vertices with triangles from Studiable instance
[F, V] = surf2patch(X, Y, S.Z, 'triangles');

% If base is asked, add faces and vertices for base 
if options.base
    if options.baseThickness > 0
        baseHeight = min(S.Z, [], 'all') ...
            - options.baseThickness ./ 1000;
    elseif options.baseThickness < 0
        baseHeight = max(S.Z, [], 'all') ...
            - options.baseThickness ./ 1000;
    else
        baseHeight = min(S.Z, [], 'all');
    end

    [F, V] = addBase(F, V, baseHeight);

end

% Create mesh from faces and vertices
T = triangulation(F, V);

% Write mesh into a .stl file
stlwrite(T, filename, options.fileFormat);

end

%% Helper functions
function [F, V] = addBase(F, V, baseheight)
% Add a base to the mesh

% Create mesh for original Studiable instance from faces and vertices
T = triangulation(F, V);

% Select edges at the boundary of the mesh
meshBoundary = T.freeBoundary;
if ~isempty(meshBoundary)
    % Close vertices from boundary
    boundaryVertices = meshBoundary([1:end 1], 1);

else
    boundaryVertices = zeros(0,1);

end

% Copy vertices from original mesh
V_extrude = V;

% Update Z-coordinates of copied vertices at the desirable height
% This results in vertices for a flat base
V_extrude(:, 3) = baseheight;

% Select boundary vertices from original mesh and flat base
% These are the vertices for the base walls
V_wall = [V(boundaryVertices,:); V_extrude(boundaryVertices,:)];

% Get the number of wall vertices on each part of the mesh
nWallVertices = length(V_wall) / 2;

% Preallocate memory for the wall faces
F_wall = zeros(2 * (nWallVertices - 1), 3);

% Compute the faces for the base walls
for k = 1:nWallVertices - 1
    F_wall(k,:) = [k + 1
                   k
                   k+nWallVertices];

    F_wall(k + nWallVertices - 1,:) = [k + nWallVertices
                                       k + 1 + nWallVertices
                                       k + 1];
end

% Determine if vertices are pointed in or out based on first vertex
testNormal = cross(V(F(1,2),:) - V(F(1,1),:), ...
                   V(F(1,3),:) - V(F(1,1),:));

% Determine offset on Z-axis of the first vertex
firstVertZoffset = baseheight(1) - V(1,3);

% If the first vertex points in compared to base orientation,
% make all vertices points out
if sign(testNormal(3)) == sign(firstVertZoffset)
    F = fliplr(F);

end

% Get number of boundary vertices
n = length(boundaryVertices);

% Add a centroid vertex to the base
V_extrude = [mean(V_extrude,1); V_extrude(boundaryVertices,:)];

% Determine if new faces are pointed in or out based on first vertex
testNormal = cross(...
    V_extrude(2,:) - V_extrude(1,:),...
    V_extrude(3,:) - V_extrude(1,:));

% Correct orientation of new faces if required
if sign(testNormal(3)) == sign(baseheight)
    F_extrude = [ones(n - 1,1), (2:n)', [(3:n)'; 2]];

else
    F_extrude = [[(3:n)'; 2], (2:n)', ones(n - 1,1)];

end

% Combine faces and vertices from original mesh, base and base walls
F = [F;                           
     F_wall + size(V,1);                       
     F_extrude + size(V,1) + size(V_wall,1)];

V = [V;
     V_wall;
     V_extrude];

% Clean up vertices that are not referenced by faces
uniqueF = unique(F(:));
V = V(uniqueF,:);

end
