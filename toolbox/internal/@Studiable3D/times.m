function S = times(S, value)
% times - Implement element-wise matrix multiplication in Studiable3D
% instance
%
% Syntax
%
%     S = S1 .* S2
%     S = S1 .* value
%
% Description
%
%     Multiply another Studiable3D instance or a value from a Studiable3D
%     instance element-wise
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
%     % Multiply by a Studiable3D instance
%     A = Surface('Abrasion.sur');
%     B = A;
%     Sresult = A .* B;
%
% Example 2
%
%     % Multiply by a value
%     A = Surface('Abrasion.sur');
%     Sresult = A .* 2;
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
    if S.Nx == value.Nx && S.Ny == value.Ny
        % Perform element-wise matrix multiplication
        S.Z = S.Z .* value.Z;
        
    else
        % Raise size error
        error("RAS:Surface:sizeDimensionsMustMatch", ...
              "Class instances have different sizes.");

    end

% Check if value is a numeric value
elseif isnumeric(value)
    % Perform element-wise matrix multiplication
    S.Z = S.Z .* value;

end