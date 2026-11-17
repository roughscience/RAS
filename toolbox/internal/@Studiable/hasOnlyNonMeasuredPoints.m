function result = hasOnlyNonMeasuredPoints(S)
% hasOnlyNonMeasuredPoints - check if only non-measured points exist in a
% Studiable instance
%
% Syntax
%
%     result = S.hasOnlyNonMeasuredPoints()
%
% Description
%
%     hasOnlyNonMeasuredPoints returns true if all points are not
%     measured in a Studiable instance.
%
% Input arguments
%
%     S         Studiable
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     result    logical
%
% Example 1
%
%     % Check if only non-measured points exist in a Surface instance
%     S = Surface("Abrasion.sur");
%     result = S.hasOnlyNonMeasuredPoints();
%
% See also: Studiable, Surface, Profile, hasNonMeasuredPoints
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/11/2026

arguments
    S Studiable

end

% Check if only non-measured points exist in the Z-field
result = all(isnan(S.Z), "all");
