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
    % Compute gradient along X-axis
    Gdx = gradient(P.Z, P.dx);

    % Compute Rdl
    parameters.Rdl = sum( ...
        sqrt(P.dx .^2 + (P.Z(2:end) - P.Z(1:end-1)).^2));

    %% WIP
    % % parameters.Rdq = rms(rad2deg(atan2(Gdx))); % NOK
    % parameters.Rdq = rms(atan(P.Z));

    % % If no, do calculations
    % % Compute gradients
    % [Gdx, Gdy] = gradient(S.Z, S.dy, S.dx);
    % 
    % % Compute Sdq
    % parameters.Sdq = sqrt(sqrt(mean(Gdx .^ 2 + Gdy .^ 2, ...
    %                  'all', 'omitnan')));
    % 
    % Compute Sdr
    % parameters.Rdr = 100 * mean(sqrt(1 + Gdx .^ 2) - 1, ...
    %                        'all', 'omitnan'); % NOK
    % parameters.Rdr = parameters.Rdl/(P.Nx - 1) .* P.dx;  % NOK

end