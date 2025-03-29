function S = times(S, value)
% times - Implement element-wise matrix multiplication in Surface class
%
% Syntax
%
%     S = S1 .* S2
%     S = S1 .* value
%
% Description
%
%     Multiply another Surface instance or a value from a Surface Instance
%     element-wise
%
% Input arguments
%
%     value  Surface instance or numeric value 
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     S     Surface object (Surface)
%
% Example 1
%
%     % Multiply by a Surface instance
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

% Check if value is a Surface instance
if isa(value, 'Surface')
    % Check if Z matrice sizes are equal
    if S.Nx == value.Nx && S.Ny == value.Ny
        % Perform element-wise matrix multiplication
        S.Z = S.Z .* value.Z;
    else
        % Raise size error
        error('Surface objects 1 and 2 have different sizes.')
    end

% Check if value is a numeric value
elseif isnumeric(value)
    % Perform element-wise matrix multiplication
    S.Z = S.Z .* value;

end