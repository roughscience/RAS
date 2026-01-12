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
%     according to ISO 25 178-2 and stores results in a structure
%
% Input arguments
%
%     S     Studiable3D instance (Studiable3D)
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
    % Compute gradients
    [Gdx, Gdy] = gradient(S.Z, S.dy, S.dx);

    % Compute Sdq
    parameters.Sdq = sqrt(sqrt(mean(Gdx .^ 2 + Gdy .^ 2, ...
                     'all', 'omitnan')));

    % Compute Sdr
    parameters.Sdr = 100 * mean(sqrt(1 + Gdx .^ 2 + Gdy .^ 2) - 1, ...
                           'all', 'omitnan');
    
end