function S = minus(S, value)
% minus - Implement substraction in Studiable3D instance
%
% Syntax
%
%     S = S1 - S2
%     S = S1 - value
%
% Description
%
%     Subtract another Studiable3D instance or a value from a Studiable3D
%     instance
%
% Input arguments
%
%     value  Studiable3D instance or numeric value 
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
%     % Substract a Surface instance
%     A = Surface('Abrasion.sur');
%     B = A;
%     Sresult = A - B;
%
% Example 2
%
%     % Substract a value
%     A = Surface('Abrasion.sur');
%     Sresult = A - 2;
%
% See also: plus, mtimes, mdivide
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/03/2025

% arguments
%     S {mustBeA(S, "Surface")}
%     value {mustBeA(value, "Surface") || mustBeNumeric}
% end

% Check if value is the same class as S
if isa(value, class(S))
    % Check if Z matrice sizes are equal
    if S.Nx == value.Nx && S.Ny == value.Ny
        % Perform substraction
        S.Z = S.Z - value.Z;
        
    else
        % Raise size error
        error("RAS:Surface:sizeDimensionsMustMatch", ...
              "Class instances have different sizes.");
        
    end

% Check if value is a numeric value
elseif isnumeric(value)
    % Perform substraction
    S.Z = S.Z - value;

end