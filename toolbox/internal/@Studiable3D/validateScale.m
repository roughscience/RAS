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
%     range.
%
% Input arguments
%
%     S      Studiable3D
%     scales double
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     scales double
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

% Determine the scale range of the Studiable3D instance
allowedScaleRange = S.scaleRange();

% Keep scales inside the scale range of the Studiable3D instance
scales = scales(scales >= allowedScaleRange(1) ...
              & scales <= allowedScaleRange(2));

% Raise error if scales is empty
if isempty(scales)
    error("RAS:Studiable3D:emptyScales", ...
          "All scales are outside the instance scale range.");

end