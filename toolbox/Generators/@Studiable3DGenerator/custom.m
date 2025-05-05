function S = custom(SG, f, domain)
% custom - Generate a custom Studiable3D instance based on mathematical
% expression
%
% Syntax
%
%     S = custom(SG, f, domain)
%
% Description
%
%     custom creates a Studiable3D instance filled with a surface from a
%     mathematical expression
%
% Input arguments
%
%     SG        SurfaceGenerator
%     g         function_handle
%     domain    Double
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     S     Studiable3D instance (Studiable3D)
%
% Example 1
%
%     % Generate a custom Studiable3D instance
%     SG = SurfaceGenerator(512, 0.1);
%     f = @(x, y) sin(x) .* sin(y);
%     S = SG.custom(200, f, [-pi pi -pi pi]);
%
% See also: Studiable3DGenerator, Studiable3D, Surface
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 05/05/2025

arguments
    SG Studiable3DGenerator
    f function_handle
    domain (4,1) = [0 1 0 1];
end

% Create Studiable3D placeholder
S = SG.template();

% Define domain grid
[X, Y] = meshgrid(linspace(domain(1), domain(2), SG.Nx), ...
                  linspace(domain(3), domain(4), SG.Ny));
              
% Apply function f to the grid
S.Z = f(X, Y);