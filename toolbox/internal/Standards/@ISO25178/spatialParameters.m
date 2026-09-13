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
    [minT, maxT] = getContourExtrema(S, s);

    % Compute Sal and Str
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
function [minContourDistance, maxContourDistance] = getContourExtrema(S, s)
% Find the shortest and the furthest distance to center of the threshold
% contour

% Get the coordinates of the center of the map
centerPosition = floor(size(S.Z) ./ 2) + 1;

% Find all points greater or equal to threshold
mask = S.Z >= s;

% Apply dilatation to keep points just after crossing the threshold
% This is mandatory to compute the interpolated contour at the exact
% threshold value later
se = strel("disk", 1);
mask = imdilate(mask, se);

% Keep the central blob according to the ISO 25 178-2 standard and
% check if central blob reaches map border
[mask, blobAtBorder] = keepBlobAtPosition(mask, centerPosition);

% Only keep values in the central blob to avoid detection of multiple
% contours linked to secondary blobs.
S.Z(~mask) = NaN;

% Find the interpolated contour at the exact threshold value for better
% precision
contourData = contourc(S.Z, [s s]);

% Format data to keep only XY positions of each point on the contour
% See output format of the contourc function for more details
contourMask = contourData(1,:) == s;
contourData(:, contourMask) = [];

% Compute the distance between the contour point and the central point
contourDistanceToCenter = contourData ...
                        - [centerPosition(2); centerPosition(1)];
contourDistanceToCenter = contourDistanceToCenter .* [S.dx; S.dy];
contourDistanceToCenter = sqrt(contourDistanceToCenter(1,:) .^ 2 ...
                             + contourDistanceToCenter(2,:) .^ 2);

% Get the contour point at the shortest distance to center
minContourDistance = min(contourDistanceToCenter, [], "all", "omitnan");

if blobAtBorder
    % If the central blob reaches the map border, the furthest distance is
    % defined as NaN according to the ISO 25 178-2 standard
    maxContourDistance = NaN;

else
    % Else, get the contour point at the furthest distance to center
    maxContourDistance = max(contourDistanceToCenter, [], "all", ...
                             "omitnan");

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
