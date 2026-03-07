function S = template(SG)
% template - Create an empty Surface instance based on SurfaceGenerator 
% properties
%
% Syntax
%
%     S = SG.template()
%
% Description
%
%     template creates an empty Surface instance used by SurfaceGenerator
%     methods.
%
% Input arguments
%
%     SG    Surface instance (Surface)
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
%     % Prepare Surface instance
%     S = SG.template();
%
% See also: Studiable3DGenerator, Surface
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 05/05/2025

arguments
    SG SurfaceGenerator

end

% Create empty Surface instance
S = Surface([SG.Ny SG.Nx]);

% Fill resolutions in Surface instance
S.dx = SG.dx;
S.dy = SG.dy;
S.dz = SG.dz;
