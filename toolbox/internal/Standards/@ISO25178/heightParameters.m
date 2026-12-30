function parameters = heightParameters(S)
% heightParameters - Compute height parameters of a Studiable3D
% instance
%
% Syntax
%
%     parameters = ISO25178.heightParameters(S)
%
% Description
%
%     heightParameters computes roughness height parameters according to
%     ISO 25 178-2 and stores results in a structure.
%
% Input arguments
%
%     S           Studiable3D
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
%     % Compute roughness height parameters
%     result = ISO25178.heightParameters(S);
%
% See also: ISO25178, Surface, fieldParameters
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

% Set reference line to zero
S = S - mean(S.Z, "all", "omitnan");

% Determine number of measured points
nMeasuredPoints = numel(find(~isnan(S.Z)));

% Compute Sq
parameters.Sq = sqrt(sum(S.Z .* S.Z, "all", "omitnan") ...
               ./ nMeasuredPoints);

% Compute Ssk
parameters.Ssk = sum(S.Z .* S.Z .* S.Z, "all", "omitnan") ...
                ./ (nMeasuredPoints .* parameters.Sq .^3);

% Compute Sku
parameters.Sku = sum(S.Z .* S.Z .* S.Z .* S.Z, "all", "omitnan") ...
                 ./ (nMeasuredPoints .* parameters.Sq .^ 4);

% Compute Sp
parameters.Sp = abs(max(S.Z, [], "all", "omitnan"));

% Compute Sv
parameters.Sv = abs(min(S.Z, [], "all", "omitnan"));

% Compute Sz
parameters.Sz = parameters.Sp + parameters.Sv;

% Compute Sa
parameters.Sa = mean(abs(S.Z - mean(S.Z, "all", "omitnan")), ...
    "all", "omitnan");
