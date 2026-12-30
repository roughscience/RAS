function parameters = hybridParameters(P)
% hybridParameters - Compute hybrid parameters of a Studiable2D
% instance
%
% Syntax
%
%     parameters = ISO21920.hybridParameters(P)
%
% Description
%
%     hybridParameters computes roughness hybrid parameters according to
%     ISO 21 920-2 and stores results in a structure.
%
% Input arguments
%
%     P           Studiable2D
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
%     result = ISO21920.hybridParameters(P);
%
% See also: ISO21920, Profile, fieldParameters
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
if any(isnan(P.Z), "all")
    % If yes, hybrid parameters cannot be computed
    parameters.Rdq = NaN;
    parameters.Rda = NaN;
    parameters.Rdt = NaN;
    parameters.Rdl = NaN;
    parameters.Rdr = NaN;

else
    % Compute local slopes along X-axis in °
    localSlopes = diff(P.Z) ./ P.dx;

    % Compute the evaluation length of the Profile instance
    evaluationLength = (P.Nx - 1) .* P.dx;

    % Compute Rdq in degrees
    parameters.Rdq = sqrt(mean(localSlopes .^ 2, "omitnan"));
    parameters.Rdq = atand(parameters.Rdq);
    
    % Compute Rda in degrees
    parameters.Rda = mean(abs(localSlopes), "omitnan");
    parameters.Rda = atand(parameters.Rda);

    % Compute Rdt in degrees
    parameters.Rdt = max(abs(localSlopes));
    parameters.Rdt = atand(parameters.Rdt);

    % Compute Rdl
    parameters.Rdl = sum( ...
        sqrt(P.dx .^2 + (P.Z(2:end) - P.Z(1:end-1)) .^ 2));

    % Compute Rdr
    parameters.Rdr = 100 .* (parameters.Rdl ./ evaluationLength - 1);

end
