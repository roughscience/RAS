function S = fill(S)
% fill - Fill non-measured points in Surface class
%
% Syntax
%
%     S = S.fill()
%
% Description
%
%     fill replaces non-measured points, represented by NaN, with value
%     computed from neighboring points.
%
% Input arguments
%
%     S     Surface object (Surface)
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     S     Surface object (Surface)
%
% Example 1
%
%     % Fill non-measured points
%     S = S.fill();
%
%
% See also: Surface
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/03/2025

% Replace NaN with values depending on neighboring points
% S.Z = inpaint_nans(S.Z);
NMPMask = isnan(S.Z);
S.Z(NMPMask) = 0;
S.Z = inpaintCoherent(S.Z, NMPMask);

% Update non-measured points percentage
S.NMPpercent = 100 .* sum(isnan(S.Z), 'all') ./ (S.Ny .* S.Nx);
