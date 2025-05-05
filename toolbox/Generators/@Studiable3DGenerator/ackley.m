function S = ackley(SG)
% ackley - Generate a Studiable3D instance based on Ackley optimization
% surface
%
% Syntax
%
%     S = ackley(SG)
%
% Description
%
%     ackley creates a Studiable3D instance filled with an Ackley
%     optimization surface mathematical expression
%
% Input arguments
%
%     SG        SurfaceGenerator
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
%     % Generate an Ackley Studiable3D instance
%     SG = SurfaceGenerator(512, 0.1);
%     S = SG.ackley();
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
end

% Configure generative function
f = @(x,y) - 20 .* exp(- 0.2 .* sqrt(0.5 * (x.^2 + y.^2))) ...
                - exp(0.5 .* (cos(2 .* pi .* x) + cos(2 .* pi .* y))) ...
                + 20 + exp(1);

% Configure domain
domain = [-pi, pi, -pi, pi];

% Create Studiable3D instance
S = SG.custom(f, domain);

% Add File properties to Studiable3Dinstance
S.File = "ACKLEY";

end