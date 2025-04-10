function mat = tomatrix(S)
% tomatrix - Implement tomatrix in Studiable3D instance
%
% Syntax
%
%     A = S.resample(targetSize)
%
% Description
%
%     Convert Surface instance to matrix. Only keeps Z matrix in
%     Studiable3D instance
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
%     S     Studiable3D instance (Studiable3D)
%
% Example 1
%
%     % Convert Studiable3D instance to matrix
%     S = Surface('Abrasion.sur');
%     mat = S.tomatrix();
%
% See also: Surface, removeform
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/03/2025

% Extract S.Z matrix from Studiable3D
mat = S.Z;