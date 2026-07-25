function scales = validateScale(R, scales)
% validateScale - Validate scales regarding the scale range of a
% Studiable2D instance
%
% Syntax
%
%     scales = R.validateScale(scales)
%
% Description
%
%     validateScale checks if scales are contained inside the scale range
%     of a Studiable2D instance and remove value if outside of the scale
%     range.
%
% Input arguments
%
%     R      Studiable2D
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
%     scales = R.validateScale(100:100:1000);
%
% See also: Studiable2D, Profile, Series
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 26/07/2026

arguments
    R Studiable2D
    scales double {mustBeNonnegative, mustBeGreaterThan(scales, 0)}
    
end

% Determine the scale range of the Studiable2D instance
allowedScaleRange = R.scaleRange();

% Keep scales inside the scale range of the Studiable2D instance
scales = scales(scales >= allowedScaleRange(1) ...
              & scales <= allowedScaleRange(2));

% Raise error if scales is empty
if isempty(scales)
    error("RAS:Studiable2D:emptyScales", ...
          "All scales are outside the instance scale range.");

end