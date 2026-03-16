function parameters = computeHybridParameters(S)
% computeHybridParameters - Compute hybrid parameters of a Studiable3D
% instance
%
% Syntax
%
%     parameters = ISO25178.computeHybridParameters(S)
%
% Description
%
%     computeHybridParameters computes roughness hybrid parameters
%     according to ISO 25 178-2 and stores results in a structure.
%
% Input arguments
%
%     S           studiable3D
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     parameters  structure
%
% Example 1
%
%     % Compute roughness hybrid parameters
%     result = ISO25178.computeHybridParameters(S);
%
% See also: ISO25178, Surface, computeRoughnessParameters
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 10/05/2025

arguments
    S Studiable3D
    
end

% Check if there are non-measured points
if isnan(S.Z)
    % If yes, Sdq, Sdr cannot be computed
    parameters.Sdq = NaN;
    parameters.Sdr = NaN;

else
    % If no, do calculations
    % For Sdq and Sdr, MountainsMap computes local triangles to determine
    % the local slopes of the surface

    % Extract height values, excluding border points
    Z1 = S.Z(1:end - 1,1:end - 1);
    Z2 = S.Z(1:end - 1,2:end);
    Z3 = S.Z(2:end,1:end - 1);
    Z4 = S.Z(2:end,2:end);

    % Compute slopes for first triangle % pentes triangle 1
    dzdx1 = (Z2 - Z1) ./ S.dx;
    dzdy1 = (Z3 - Z1) ./ S.dy;
    
    % Compute slopes for second triangle
    dzdx2 = (Z4 - Z3) ./ S.dx;
    dzdy2 = (Z4 - Z2) ./ S.dy;
    
    % Compute gradients based on triangles
    g1 = sqrt(dzdx1 .^ 2 + dzdy1 .^ 2);
    g2 = sqrt(dzdx2 .^ 2 + dzdy2 .^ 2);
    
    % Compute Sdq
    parameters.Sdq = sqrt(mean([g1(:).^2 ; g2(:).^2]));

    % Define resolutions to compute area of local triangles
    v1x = S.dx;
    v1y = 0;
    v2x = 0; 
    v2y = S.dy;
    
    % Area of each local triangle is computed
    A1 = 0.5 .* sqrt((v1y .* (Z3 - Z1) - (Z2 - Z1) .* v2y) .^ 2 + ...
                    ((Z2 - Z1) .* v2x - v1x .* (Z3 - Z1)) .^ 2 + ...
                    (v1x * v2y - v1y * v2x) .^ 2);
    
    A2 = 0.5 .* sqrt((v1y .* (Z3 - Z4) - (Z2 - Z4) .* v2y) .^2 + ...
                    ((Z2 - Z4) .* v2x - v1x .* (Z3 - Z4)).^2 + ...
                    (v1x * v2y - v1y * v2x) .^ 2);
    
    % Compute surface area by adding the area of all local triangles
    areaReal = sum(A1 + A2, "all");
    
    % Compute surface projected area
    areaProjected = (S.Nx - 1) .* S.dx .* (S.Ny - 1) .* S.dy;
    
    % Compute Sdr
    parameters.Sdr = (areaReal ./ areaProjected - 1) .* 100;

end