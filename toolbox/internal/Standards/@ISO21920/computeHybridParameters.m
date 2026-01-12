function parameters = computeHybridParameters(P)
% computeHybridParameters - Compute hybrid parameters of a Studiable2D
% instance
%
% Syntax
%
%     parameters = ISO21920.computeHybridParameters(P)
%
% Description
%
%     computeHybridParameters computes roughness hybrid parameters
%     according to ISO 21 920-2 and stores results in a structure
%
% Input arguments
%
%     P           Studiable2D instance (Studiable2D)
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     parameters  Structure
%
% Example 1
%
%     % Compute roughness hybrid parameters
%     result = ISO21920.computeHybridParameters(P);
%
% See also: ISO21920, Profile, computeRoughnessParameters
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 10/05/2025

arguments
    P Studiable2D
end

% Check if there are non-measured points
if isnan(P.Z)
    % If yes, hybrid parameters cannot be computed
    parameters.Rdq = NaN;
    parameters.Rda = NaN;
    parameters.Rdt = NaN;
    parameters.Rdl = NaN;
    parameters.Rdr = NaN;

else
    % Compute local slopes along X-axis in °
    localSlopes = rad2deg(atan(diff(P.Z) ./ P.dx));

    % Compute the evaluation length of the Profile instance
    evaluationLength = (P.Nx - 1) .* P.dx;

    % Compute the 7-point formula to estimate slopes as per
    % the ISO 21920-2 standard
    deltaISize = P.Nx - 6;
    deltaI = zeros(deltaISize - 6, 1);
    kernel = [-1 9 -45 0 45 -9 1].';
    for ii = 4:P.Nx - 4
        subset = P.Z(ii-3:ii+3);
        deltaI(ii-3) = sum(subset .* kernel) ./ (60 .* P.dx);
    end

    % Compute Rdq
    parameters.Rdq = sqrt((1 ./ (deltaISize)) .* sum(deltaI .* deltaI));

    % Convert Rdq from radians to °
    parameters.Rdq = rad2deg(parameters.Rdq);

    % Compute Rda
    parameters.Rda = mean(abs(deltaI));
    
    % Convert Rda from radians to °
    parameters.Rda = rad2deg(parameters.Rda);
    
    % Compute Rdt
    parameters.Rdt = max(abs(localSlopes));

    % Compute Rdl
    parameters.Rdl = sum( ...
        sqrt(P.dx .^2 + (P.Z(2:end) - P.Z(1:end-1)).^2));

    % Compute Rdr
    parameters.Rdr = 100 .* (parameters.Rdl ./ evaluationLength - 1);

end