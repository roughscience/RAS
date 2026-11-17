function result = hasNonMeasuredPoints(S)
% hasNonMeasuredPoints - check if non-measured points exist in a Studiable
% instance
%
% Syntax
%
%     result = S.hasNonMeasuredPoints()
%
% Description
%
%     hasNonMeasuredPoints returns true if at least one point is not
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
%     % Check if non-measured points exist in a Surface instance
%     S = Surface("Abrasion.sur");
%     result = S.hasNonMeasuredPoints();
%
% See also: Studiable, Surface, Profile, hasOnlyNonMeasuredPoints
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

% Check if non-measured points exist in the Z-field
result = any(isnan(S.Z), "all");
