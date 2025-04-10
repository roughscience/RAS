function S = fill(S)
% fill - Fill non-measured points in Studiable3D instance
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
%     S     Studiable3D instance (Studiable3D)
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     S     Studiable3D instance (Studiable3D)
%
% Example 1
%
%     % Fill non-measured points
%     S = S.fill();
%
% See also: Studiable3D, Surface
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/03/2025

% Replace NaN with values depending on neighboring points
NMPMask = isnan(S.Z);
S.Z(NMPMask) = 0;
S.Z = inpaintCoherent(S.Z, NMPMask);

% Update non-measured points percentage
S.NMPpercent = 100 .* sum(isnan(S.Z), 'all') ./ (S.Ny .* S.Nx);
