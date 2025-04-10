function mat = tomatrix(S)
% tomatrix - Implement tomatrix in Studiable2D instance
%
% Syntax
%
%     mat = tomatrix(S)
%
% Description
%
%     Convert Studiable2D instance to matrix. Only keeps Z matrix in
%     Studiable2D instance
%
% Input arguments
%
%     None
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     S     Studiable2D instance (Studiable3D)
%
% Example 1
%
%     % Convert Studiable2D instance to matrix
%     P = Profile('Sandblastique.pro');
%     mat = P.tomatrix();
%
% See also: Studiable2D, Profile
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/03/2025

% Extract S.Z matrix from Studiable2D
mat = S.Z;