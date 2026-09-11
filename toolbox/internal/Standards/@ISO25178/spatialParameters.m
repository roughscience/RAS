function parameters = spatialParameters(S, s)
% spatialParameters - Compute spatial parameters of a Studiable3D
% instance
%
% Syntax
%
%     parameters = ISO25178.spatialParameters(S, s)
%
% Description
%
%     spatialParameters computes roughness spatial parameters according to
%     ISO 25 178-2 and stores results in a structure.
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
%     result = ISO25178.spatialParameters(S);
%
% See also: ISO25178, Surface, fieldParameters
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
    
    % Find extrema at threshold
    [minT, maxT] = get_min_max_threshold(S, s);
    parameters.Sal = minT;
    parameters.Str = minT ./ maxT;

    % If Sal is empty, replace value with NaN
    if isempty(parameters.Sal)
        parameters.Sal = NaN;
    
    end
    
    % If Str is empty, replace value with NaN
    if isempty(parameters.Str)
        parameters.Str = NaN;

    end

end

end

%% Helper function
function [minT, maxT] = get_min_max_threshold(S, s)

% Get the coordinates of the center of the map
centerY = floor((S.Ny + 1) ./ 2);
centerX = floor((S.Nx + 1) ./ 2);

% Define a centered grid
[x, y] = meshgrid((1:S.Nx) - centerX, (1:S.Ny) - centerY);

% Scale the centered grid with lateral resolutions
X = x .* S.dx;
Y = y .* S.dy;

% Compute distance of each element to the center of the grid
R = sqrt(X .^ 2 + Y .^ 2);

centerPosition = round([centerY, centerX]);
mask = S.Z <= s .* S.Z(centerPosition(1), centerPosition(2));
mask = ~mask;
[mask, blobAtBorder] = keepBlobAtPosition(mask, centerPosition);

se = strel("disk", 1);
mask = imdilate(mask, se);

mask = bwperim(mask, 4);

Rmask = R;
Rmask(~mask) = NaN;

minT = min(Rmask, [], "all", "omitnan");

if blobAtBorder
    maxT = NaN;

else
    maxT = max(Rmask, [], "all", "omitnan");

end

end

function [BW, isBorder] = keepBlobAtPosition(BW, position)
% Keep the blob in the binary image at a given position

binaryLabels = bwlabel(BW);
BWsize = size(BW);
BWRegion = regionprops(BW, "BoundingBox");
C = vertcat(BWRegion.BoundingBox);

Ctable = table;
Ctable.YLow = C(:,2);
Ctable.YHigh  = Ctable.YLow + C(:, 4);
Ctable.XLow = C(:,1);
Ctable.XHigh  = Ctable.XLow + C(:, 3);
Ctable.isCenter =   (position(1) >= Ctable.YLow) ...
                  & (position(1) <= Ctable.YHigh) ...
                  & (position(2) >= Ctable.XLow) ...
                  & (position(2) <= Ctable.XHigh);

Ctable.isBorder = (Ctable.YLow < 1) | (Ctable.YHigh > BWsize(1)) ...
                  | (Ctable.XLow < 1) | (Ctable.XHigh > BWsize(2));

idxBlobCenter = find(Ctable.isCenter);
BW(~(binaryLabels == idxBlobCenter)) = 0;
isBorder = Ctable.isBorder(idxBlobCenter);

end

