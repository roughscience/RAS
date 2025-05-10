function parameters = spatialparameters(S, s)
% spatialparameters - Compute spatial parameters of a Studiable3D instance
%
% Syntax
%
%     parameters = spatialparameters(S, s)
%
% Description
%
%     heightparameters computes roughness spatial parameters according to
%     ISO 25 178-2 and stores results in a structure
%
% Input arguments
%
%     S     Studiable3D instance (Studiable3D)
%     s     Real > 0 and < 1 (default = 0.2)
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     parameters  Structure
%
% Example 1
%
%     % Compute roughness spatial parameters
%     result = ISO25178.spatialparameters(S);
%
% See also: ISO25178, Surface, roughnessparameters
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 10/05/2025

arguments
    S Studiable3D
    s double {mustBeGreaterThan(s, 0), mustBeLessThan(s, 1)} = 0.2
end

% Compute binary mask over threshold s
mask = S.Z >= s .* max(S.Z, [], 'all');

% Find perimeter of binary mask)
mask = bwperim(mask);

% Determine binary mask size
masksize = size(mask);

% Find position of true values
[row, column] = find(mask);

% Adapt positions to the center of map
midpos = masksize ./ 2;
row = row - midpos(1);
column = column - midpos(2);

% Compute perimeter distance to the center of the map
distperim = sqrt((row .* S.dy).^2 + (column .* S.dx).^2);

% Determine shortest distance, i.e., Sal roughness parameter
parameters.Sal = min(distperim);

% Compute shortest distance over largest distance, i.e., Str roughness
% parameter
parameters.Str = parameters.Sal ./ max(distperim);