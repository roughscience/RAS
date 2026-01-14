function S = mrdivide(S, value)
% mrdivide - Implement matrix division in Studiable3D instance
%
% Syntax
%
%     S = S1 / S2
%     S = S1 / value
%
% Description
%
%     Divide another Studiable3D instance or a value from a Studiable3D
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
%     % Divide by a Studiable3D instance
%     A = Surface('Abrasion.sur');
%     B = A;
%     Sresult = A / B;
%
% Example 2
%
%     % Divide by a value
%     A = Surface('Abrasion.sur');
%     Sresult = A / 2;
%
% See also: plus, minus, mdivide
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/03/2025

% Check if value is the same class as S
if isa(value, class(S))
    % Check if Z matrice sizes are equal
    if S.Nx == value.Nx && S.Ny == value.Nx
        % Perform matrix division
        S.Z = S.Z / value.Z;

        % Update Studiable3D properties
        [S.Ny, S.Nx] = size(S.Z);

    else
        % Raise size error
        error("RAS:Studiable3D:innerdim", ...
              "Class instances have uncompatible sizes.");

    end

% Check if value is a numeric value
elseif isnumeric(value)
    % Perform matrix division
    S.Z = S.Z / value;

end