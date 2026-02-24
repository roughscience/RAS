function scales = validateScale(S, scales)
% validateScale - Validate scales regarding the scale range of a
% Studiable3d instance
%
% Syntax
%
%     scales = S.validateScale(scales)
%
% Description
%
%     validateScale checks if scales are contained inside the scale range
%     of a Studiable3D instance and remove value if outside of the scale
%     range
%
% Input arguments
%
%     S      Studiable3D instance (Studiable3D)
%     scales Double
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     scales Double
%
% Example 1
%
%     % Validate scales
%     scales = S.validateScale(100:100:1000);
%
% See also: Studiable3D, Surface, Series
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 29/04/2025

arguments
    S Studiable3D
    scales double {mustBeNonnegative, mustBeGreaterThan(scales, 0)}
end

% Determine the highest value of lateral resolution
minStudiableScale = max([S.dy S.dx]);

% Determine the lowest value of lateral length
maxStudiableScale = max([S.dy .* (S.Ny - 1) S.dx .* (S.Nx - 1)]);

% Keep scales inside the scale range of the Studiable3D instance
scales = scales(scales >= minStudiableScale & scales <= maxStudiableScale);

% Raise error if scales is empty
if isempty(scales)
    error("RAS:Studiable3D:emptyScales", ...
          "All scales are outside the instance scale range.");

end