function S = plus(S, value)
% plus - Implement add in Studiable3D instance 
%
% Syntax
%
%     S = plus(S, value)
%
% Description
%
%     Add another Studiable3D instance or a value to a Studiable3D
%     instance.
%
% Input arguments
%
%     S      Studiable3D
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
%     % Add a Studiable3D instance
%     S = S1 + S2;
%
% Example 2
%
%     % Add a value
%     S = S + 5;
%
% See also: Studiable3D, Surface
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/03/2025

% Check if value is the same class as S
if isa(value, class(S))
    % Check if Z array sizes are equal
    if S.Nx == value.Nx && S.Ny == value.Ny
        % Perform addition
        S.Z = S.Z + value.Z;

    else
        % Raise size error
        error("RAS:Studiable3D:sizeDimensionsMustMatch", ...
              "Class instances have different sizes.");

    end

elseif isnumeric(value)
    % Perform addition
    S.Z = S.Z + value;
    
end