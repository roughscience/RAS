function mat = tomatrix(S)
% tomatrix - Implement tomatrix in Surface class
%
% Syntax
%
%     A = S.resample(targetSize)
%
% Description
%
%     Convert Surface instance to matrix. Only keeps Z matrix in Surface
%     instance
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
%     S     Surface object (Surface)
%
% Example 1
%
%     % Resample Surface instance
%     S = Surface('Abrasion.sur');
%     mat = S.tomatrix();
%
%
% See also: Surface, removeform
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/03/2025

% Extract S.Z matrix
mat = S.Z;