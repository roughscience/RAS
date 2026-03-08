function mat = toTensor(S)
% toTensor - Implement toTensor in Studiable3D instance
%
% Syntax
%
%     mat = S.toTensor()
%
% Description
%
%     Convert Studiable3D instance to array. Only keeps Z-field matrix in
%     Studiable3D instance.
%
% Input arguments
%
%     S      Studiable3D
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     mat    double
%
% Example 1
%
%     % Convert Studiable3D instance to matrix
%     S = Surface('Abrasion.sur');
%     mat = S.toTensor();
%
% See also: Surface, removeform
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/03/2025

arguments
    S Studiable3D
    
end

% Extract S.Z matrix from Studiable3D
mat = S.Z;