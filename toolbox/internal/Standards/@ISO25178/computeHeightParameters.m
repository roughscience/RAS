function parameters = computeHeightParameters(S)
% computeHeightParameters - Compute height parameters of a Studiable3D
% instance
%
% Syntax
%
%     parameters = ISO25178.computeHeightParameters(S)
%
% Description
%
%     computeHeightParameters computes roughness height parameters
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
%     % Compute roughness height parameters
%     result = ISO25178.heightparameters(S);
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

% Compute Sa
parameters.Sa = mean(abs(S.Z - mean(S.Z, 'all', 'omitnan')), ...
    'all', 'omitnan');

% Compute Sp
parameters.Sp = abs(max(S.Z, [], 'all', 'omitnan'));

% Compute Sv
parameters.Sv = abs(min(S.Z, [], 'all', 'omitnan'));

% Compute Sz
parameters.Sz = parameters.Sp + parameters.Sv;

% Determine number of measured points
nMeasuredPoints = numel(find(~isnan(S.Z)));

% Compute Sq
parameters.Sq = sqrt(sum(S.Z .* S.Z, 'all', 'omitnan') ...
               ./ nMeasuredPoints);

% Compute Ssk
parameters.Ssk = sum(S.Z .* S.Z .* S.Z, 'all', 'omitnan') ...
                ./ (nMeasuredPoints .* parameters.Sq .^3);

% Compute Sku
parameters.Sku = sum(S.Z .* S.Z .* S.Z .* S.Z, 'all', 'omitnan') ...
                 ./ (nMeasuredPoints .* parameters.Sq .^ 4);