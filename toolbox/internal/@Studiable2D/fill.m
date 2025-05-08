function P = fill(P)
% fill - Fill non-measured points in Studiable2D instance
%
% Syntax
%
%     P = P.fill()
%
% Description
%
%     fill replaces non-measured points, represented by NaN, with value
%     computed from neighboring points.
%
% Input arguments
%
%     P     Studiable2D instance (Studiable2D)
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     P     Studiable3D instance (Studiable2D)
%
% Example 1
%
%     % Fill non-measured points
%     P = P.fill();
%
% See also: Studiable2D, Profile
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 08/05/2025

% Replace NaN with values depending on neighboring points
P.Z = fillmissing(P.Z, 'spline');

% Update non-measured points percentage
P.NMPpercent = 100 .* sum(isnan(P.Z)) ./ P.Nx;
