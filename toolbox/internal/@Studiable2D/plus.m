function P = plus(P, value)
% plus - Implement add in Studiable2D instance 
%
% Syntax
%
%     P = plus(P, value)
%
% Description
%
%     Add another Studiable2D instance or a value to a Studiable2D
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
%     % Add a Studiable2D instance
%     P = P1 + P2;
%
% Example 2
%
%     % Add a value
%     P = P + 5;
%
% See also: Studiable2D, Profile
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
        % Perform addition
        P.Z = P.Z + value.Z;

    else
        % Raise size error
        error("RAS:Studiable2D:sizeDimensionsMustMatch", ...
              "Class instances have different sizes.")

    end

elseif isnumeric(value)
    % Perform addition
    P.Z = P.Z + value;
    
end