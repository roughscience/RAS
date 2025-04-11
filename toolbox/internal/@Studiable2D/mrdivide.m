function P = mrdivide(P, value)
% mrdivide - Implement matrix division in Studiable2D instance
%
% Syntax
%
%     P = mrdivide(P, value)
%
% Description
%
%     Divide another Studiable2D instance or a value from a Studiable2D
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
%     % Divide by a Studiable2D instance
%     A = Profile('Abrasion.pro');
%     B = A;
%     Presult = A / B;
%
% Example 2
%
%     % Divide by a value
%     A = Profile('Abrasion.pro');
%     Presult = A / 2;
%
% See also: Studiable2D, Profile, plus, minus, mdivide
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 11/04/2025

% Check if value is the same class as S
if isa(value, class(P))
    % Check if Z matrice sizes are equal
    if P.Nx == value.Nx
        % Perform matrix division
        P.Z = P.Z / value.Z;
    else
        % Raise size error
        error('Class instances have different sizes.')
    end

% Check if value is a numeric value
elseif isnumeric(value)
    % Perform matrix division
    P.Z = P.Z / value;

end