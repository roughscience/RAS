function P = rdivide(P, value)
% rdivide - Implement element-wise matrix division in Studiable2D instance
%
% Syntax
%
%     P = rdivide(P, value)
%
% Description
%
%     Divide another Studiable3D instance or a value from a Studiable2D
%     instance element-wise
%
% Input arguments
%
%     P     Studiable2D instance (Studiable)
%     value  Studiable2D instance or numeric value 
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     P     Studiable2D instance (Studiable)
%
% Example 1
%
%     % Divide by a Studiable2D instance
%     A = Profile('Abrasion.pro');
%     B = A;
%     Presult = A ./ B;
%
% Example 2
%
%     % Divide by a value
%     A = Profile('Abrasion.pro');
%     Presult = A ./ 2;
%
% See also: Studiable2D, Profile, plus, minus, mrdivide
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
        % Perform element-wise matrix division
        P.Z = P.Z ./ value.Z;

    else
        % Raise size error
        error("RAS:Studiable2D:sizeDimensionsMustMatch", ...
              "Class instances have different sizes.");

    end

% Check if value is a numeric value
elseif isnumeric(value)
    % Perform element-wise matrix division
    P.Z = P.Z ./ value;

end