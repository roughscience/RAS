function P = uminus(P)
% uminus - Implement unary minus in Studiable2D instance
%
% Syntax
%
%     P = -P
%
% Description
%
%     Get negative value of Studiable2D instance
%
% Input arguments
%
%     P  Studiable2D instance 
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     P     Studiable2D instance (Studiable2D)
%
% Example 1
%
%     % Get negative value of Profile instance
%     A = Profile('skin.pro');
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
    P {mustBeA(P, "Studiable2D")}
end

% Get negative value of Z field
P.Z = -P.Z;
