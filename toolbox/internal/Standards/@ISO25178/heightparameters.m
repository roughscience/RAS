function parameters = heightparameters(S)

arguments
    S Studiable3D
end

% Compute Sa
parameters.Sa = mean(abs(S.Z), 'all', 'omitnan');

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