function parameters = computeSpatialParameters(S, s)
% computeSpatialParameters - Compute spatial parameters of a Studiable3D
% instance
%
% Syntax
%
%     parameters = ISO25178.spatialparameters(S, s)
%
% Description
%
%     computeSpatialParameters computes roughness spatial parameters
%     according to ISO 25 178-2 and stores results in a structure.
%
% Input arguments
%
%     S             Studiable3D instance (Studiable3D)
%     s             double (0 < value  < 1, default = 0.2)
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     parameters    structure
%
% Example 1
%
%     % Compute roughness spatial parameters
%     result = ISO25178.computeSpatialParameters(S);
%
% See also: ISO25178, Surface, computeRoughnessParameters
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

if any(isnan(S.Z))
    % If the Surface instance contains non-measured points, set Sal and Str
    % to NaN
    parameters.Sal = NaN;
    parameters.Str = NaN;

else

    % Autocorrelate the Z-field of the Surface instance
    S = S.autocorrelate();
    
    % Compute binary mask over threshold s
    mask = S.Z >= s .* max(S.Z, [], 'all');
    
    % Find perimeter of binary mask)
    mask = bwperim(mask);
    
    % Determine binary mask size
    maskSize = size(mask);
    
    % Find position of true values
    [row, column] = find(mask);
    
    % Adapt positions to the center of map
    midpos = maskSize ./ 2;
    row = row - midpos(1);
    column = column - midpos(2);
    
    % Compute perimeter distance to the center of the map
    distPerim = sqrt((row .* S.dy).^2 + (column .* S.dx).^2);
    
    % Determine shortest distance, i.e., Sal roughness parameter
    parameters.Sal = min(distPerim);
    
    % If Sal is empty, replace value with NaN
    if isempty(parameters.Sal)
        parameters.Sal = NaN;
    
    end
    
    % Compute shortest distance over largest distance, i.e., Str roughness
    % parameter
    parameters.Str = parameters.Sal ./ max(distPerim);
    
    % If Str is empty, replace value with NaN
    if isempty(parameters.Str)
        parameters.Str = NaN;
    
    end

end