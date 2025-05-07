function parameters = spatialparameters(S, s)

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