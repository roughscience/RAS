function S = rescale(S, a, b)
% rescale - rescale data in a Studiable instance
%
% Syntax
%
%     S = rescale(S, a, b)
%
% Description
%
%     rescale rescales data in a Studiable instance between a and b
%
% Input arguments
%
%     S    Studiable instance (Studiable)
%     a    Double
%     b    Double
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     S    Studiable instance (Studiable)
%
% Example 1
%
%     % Rescale data between 0 and 1
%     S = Surface("Abrasion.sur");
%     S = S.rescale();
%
% Example 2
%
%     % Rescale data between -1 and 1
%     S = Surface("Abrasion.sur");
%     S = S.rescale(-1, 1);
%
% See also: Studiable, Surface, Profile
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/05/2025

arguments
    S Studiable
    a double = 0
    b double {mustBeGreaterThan(b, a)} = 1

end

% Rescale data in the Z field
S.Z = rescale(S.Z, a, b);