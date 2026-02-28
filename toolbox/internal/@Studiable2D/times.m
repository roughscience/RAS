function P = times(P, value)
% times - Implement element-wise matrix multiplication in Studiable2D
% instance
%
% Syntax
%
%     P = times(P, value)
%
% Description
%
%     Multiply another Studiable2D instance or a value from a Studiable2D
%     instance element-wise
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
%     % Multiply by a Studiable2D instance
%     A = Profile('Abrasion.pro');
%     B = A;
%     Presult = A .* B;
%
% Example 2
%
%     % Multiply by a value
%     A = Profile('Abrasion.pro');
%     Presult = A .* 2;
%
% See also: Studiable2D, Profile, plus, minus
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 11/04/2025

% Check if value is the same class as P
if isa(value, class(P))
    % Check if Z matrice sizes are equal
    if P.Nx == value.Nx
        % Perform element-wise matrix multiplication
        P.Z = P.Z .* value.Z;

    else
        % Raise size error
        error("RAS:Studiable2D:sizeDimensionsMustMatch", ...
              "Class instances have different sizes.");

    end

% Check if value is a numeric value
elseif isnumeric(value)
    % Perform element-wise matrix multiplication
    P.Z = P.Z .* value;

end