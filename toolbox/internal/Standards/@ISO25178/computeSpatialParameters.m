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
%     S             Studiable3D
%     s             double       Threshold for central blob detection in
%                                the autocorrelated map (0 < value < 1)
%                                {0.2} as defined in ISO 25 178-2 standard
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
    
    % Get the coordinates of the center of the map
    centerY = (S.Ny + 1) ./ 2;
    centerX = (S.Nx + 1) ./ 2;

    % Define a centered grid
    [x, y] = meshgrid((1:S.Nx) - centerX, (1:S.Ny) - centerY);

    % Scale the centered grid with lateral resolutions
    X = x .* S.dx;
    Y = y .* S.dy;

    % Compute distance of each element to the center of the grid,
    R = sqrt(X .^ 2 + Y .^ 2);
    
    % Define number of angles to explore in the central blob
    nAngles = 360;

    % Define number of points along the dimension with highest number of
    % points
    nR = max(S.Ny, S.Nx);

    % Define angles to test in the central blob
    angles = linspace(-pi, pi, nAngles);

    % Create a polar grid
    rLinear = linspace(0, max(R, [], "all"), nR);
    [thetaGrid, rGrid] = meshgrid(angles, rLinear);
    
    % Interpolate the centered grid into the polar grid
    ACFPolar = interp2(X, Y, S.Z, ...
                    rGrid .* cos(thetaGrid), rGrid .* sin(thetaGrid), ...
                    "linear");
    
    % Apply threshold to keep values below threshold
    below = ACFPolar <= s;
    
    % Preallocate array to store minimum radius, i.e., potential Sal values
    SalDirectional = nan(1, nAngles);
    
    % Loop through defined angles
    for k = 1:nAngles
        % Find the index of the first point below threshold for the current
        % angle
        idx = find(below(:,k), 1, "first");

        if ~isempty(idx) && idx > 1
            % If not empty and index higher than one, retrieve values for
            % the current point and the previous one
            r1 = rLinear(idx - 1);
            r2 = rLinear(idx);
            z1 = ACFPolar(idx - 1, k);
            z2 = ACFPolar(idx, k);

            if z2 ~= z1
                % If Z1 and Z2 values are different, find interpolated
                % value of rLinear
                SalDirectional(k) = r1 ...
                    + (s - z1) .* (r2 - r1) ./ (z2 - z1);

            else
                % Else, keep the current value of rLinear as the current
                % and previous values are equal
                SalDirectional(k) = r1;

            end

        end

    end
    
    % Compute Sal and Str
    parameters.Sal = min(SalDirectional, [], "omitnan");
    parameters.Str = parameters.Sal ./ max(SalDirectional, [], "omitnan");

    % If Sal is empty, replace value with NaN
    if isempty(parameters.Sal)
        parameters.Sal = NaN;
    
    end
    
    % If Str is empty, replace value with NaN
    if isempty(parameters.Str)
        parameters.Str = NaN;

    end

end