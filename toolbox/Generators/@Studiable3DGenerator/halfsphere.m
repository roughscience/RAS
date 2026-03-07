function S = halfsphere(SG, radius)
% halfsphere - Generate a Studiable3D instance with a halfsphere
%
% Syntax
%
%     S = SG.halfsphere(radius)
%
% Description
%
%     halfsphere creates a Studiable3D instance filled with a half sphere.
%
% Input arguments
%
%     SG        SurfaceGenerator
%     radius    double
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     S         Studiable3D instance (Studiable3D)
%
% Example 1
%
%     % Generate an half sphere Studiable3D instance
%     SG = SurfaceGenerator(512, 0.1);
%     S = SG.halfsphere(30);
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
    radius (1,1) double

end

% Configure generative function
f = @(x, y) - real(sqrt(- (x.^2) - (y.^2) + radius.^2));

% Configure domain
domain = [-SG.Ny/2+1, SG.Ny/2, -SG.Nx/2+1, SG.Nx/2];

% Create Studiable3D instance
S = SG.custom(f, domain);

% Add File properties to Studiable3Dinstance
S.File = "HALFSPHERE_" + radius;

end