function S = uminus(S)
% uminus - Implement unary minus in Studiable3D instance
%
% Syntax
%
%     S = -S
%
% Description
%
%     Get negative value of Studiable3D instance
%
% Input arguments
%
%     S  Studiable3D instance 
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
%     % Get negative value of Surface instance
%     A = Surface('Abrasion.sur');
%     B = - A;
%
% See also: minus, mtimes, mdivide
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 22/04/2025

arguments
    S {mustBeA(S, "Studiable3D")}
end

% Get negative value of Z field
S.Z = -S.Z;
