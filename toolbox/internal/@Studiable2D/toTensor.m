function mat = toTensor(P)
% toTensor - Implement toTensor in Studiable2D instance
%
% Syntax
%
%     mat = P.toTensor()
%
% Description
%
%     Convert Studiable2D instance to array. Only keeps Z matrix in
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
%     mat = P.toTensor();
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
mat = P.Z;