function parameters = hybridparameters(P)
% hybridparameters - Compute hybrid parameters of a Studiable2D instance
%
% Syntax
%
%     parameters = hybridparameters(P)
%
% Description
%
%     hybridparameters computes roughness hybrid parameters according to
%     ISO 21 920-2 and stores results in a structure
%
% Input arguments
%
%     P                         Studiable2D instance (Studiable2D)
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
%     result = ISO21920.hybridparameters(S);
%
% See also: ISO21920, Profile, roughnessparameters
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
    % If yes, Sdq, Sdr cannot be computed
    parameters.Rdq = NaN;
    parameters.Rdr = NaN;

else
    % Compute local slopes along X-axis in °
    localslopes = rad2deg(atan(diff(P.Z) ./ P.dx));

    % Compute the evaluation length of the Profile instance
    evaluationLength = (P.Nx - 1) .* P.dx;

    %% WIP
    % localslopes = rad2deg(atan(diff(P.Z)));

    % parameters.Rdq = rms(rad2deg(atan(diff(P.Z) ./ P.dx))); % NOK --> Should be 7.04°
    % parameters.Rdqrms = rms(localslopes);
    % parameters.Rdqrms2 = rms(1./(P.Nx .* P.dx) .* sum(localslopes.^2));
    % 
    % parameters.Rdq = sqrt(sum(localslopes .* localslopes) ./ P.Nx ./ P.dx);
    % 
    % parameters.Rdq = sqrt(1 .* sum(localslopes .* localslopes));
    % 
    % parameters.Rda = mean(abs(localslopes)); % NOK --> Should be 4.41°, currently 4.3264
    % parameters.Rda = mean(localslopes); % NOK
    % parameters.Rda2 = 1./ (numel(localslopes) - 10) .* sum(abs(localslopes));

    %% Validated parameters
    
    % Compute Rdt
    parameters.Rdt = max(abs(localslopes));

    % Compute Rdl
    parameters.Rdl = sum( ...
        sqrt(P.dx .^2 + (P.Z(2:end) - P.Z(1:end-1)).^2));

    % Compute Rdr
    parameters.Rdr = 100 .* (parameters.Rdl ./ evaluationLength - 1);

end