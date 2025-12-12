function P = mtimes(P, value)
% mtimes - Implement matrix multiplication in Studiable2D instance
%
% Syntax
%
%     P = mtimes(P, value)
%
% Description
%
%     Multiply another Studiable2D instance or a value from a Studiable2D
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
%     % Multiply by a Studiable2D instance
%     A = Profile('Abrasion.pro');
%     B = A;
%     Presult = A * B;
%
% Example 2
%
%     % Multiply by a value
%     A = Profile('Abrasion.sur');
%     Presult = A * 2;
%
% See also: plus, minus, mdivide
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
        % Perform matrix multiplication
        % ProfileZ = P.Z.';
        % P.Z = ProfileZ .* value.Z;
        P.Z = P.Z .* value.Z;
    else
        % Raise size error
        error('Class instances have different sizes.')
    end
   
% Check if value is a numeric value
elseif isnumeric(value)
    % Perform matrix multiplication
    P.Z = P.Z * value;

end