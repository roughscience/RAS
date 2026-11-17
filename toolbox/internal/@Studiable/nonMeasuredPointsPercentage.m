function ratio = nonMeasuredPointsPercentage(S)
% nonMeasuredPointsPercentage - get the ratio of non-measured points in a
% Studiable-derived instance
%
% Syntax
%
%     result = S.nonMeasuredPointsPercentage()
%
% Description
%
%     nonMeasuredPointsPercentage returns the ratio (%) of non-measured
%     points in a Studiable-derived instance.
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
%     ratio    double
%
% Example 1
%
%     % Get the ratio of non-measured points in a Surface instance
%     S = Surface("Abrasion.sur");
%     ratio = S.nonMeasuredPointsPercentage();
%
% See also: Studiable, hasNonMeasuredPoints, hasOnlyNonMeasuredPoints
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

% Get the ratio of non-measured points in a Studiable-derived class in
% percentage
ratio = sum(isnan(S.Z), "all") ./ numel(S.Z);
