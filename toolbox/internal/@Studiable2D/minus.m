function P = minus(P, value)
% minus - Implement substraction in Studiable2D instance
%
% Syntax
%
%     P = minus(P, value)
%
% Description
%
%     Subtract another Studiable2D instance or a value from a Studiable2D 
%     instance
%
% Input arguments
%
%     value  Studiable2D instance or numeric value 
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
%     % Substract a Profile instance
%     A = Profile('Abrasion.pro');
%     B = A;
%     Sresult = A - B;
%
% Example 2
%
%     % Substract a value
%     A = Profile('Abrasion.pro');
%     Sresult = A - 2;
%
% See also: Profile, plus, mtimes
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 11/04/2025

% arguments
%     S {mustBeA(S, "Surface")}
%     value {mustBeA(value, "Surface") || mustBeNumeric}
% end

% Check if value is the same class as P
if isa(value, class(P))
    % Check if Z matrice sizes are equal
    if P.Nx == value.Nx
        % Perform substraction
        P.Z = P.Z - value.Z;
    else
        % Raise size error
        error('Class instances have different sizes.')
    end

% Check if value is a numeric value
elseif isnumeric(value)
    % Perform substraction
    P.Z = P.Z - value;

end