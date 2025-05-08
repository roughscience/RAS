function parameters = heightparameters(P, options)

arguments
    P Studiable2D
    options.evaluationSectionNumber double = 5
end

% Compute Ra
parameters.Ra = mean(abs(P.Z - mean(P.Z)), 'omitnan');

% Compute Rq
parameters.Rq = rms(P.Z, 'omitnan');

% Compute Rsk
parameters.Rsk = skewness(P.Z);

% Compute Rsku
parameters.Rku = kurtosis(P.Z);


% Get profile sections according to ISO 21920-2 standard
sections = ISO21920.getsections(P, ...
    evaluationSectionNumber = options.evaluationSectionNumber);

% Compute Rt
parameters.Rt = max(P.Z, [], 'omitnan') - min(P.Z, [], 'omitnan');

% Compute Rpt
parameters.Rpt = max(cellfun(@(x) max(x, [], 'omitnan'), sections), ...
                     [], 'omitnan');

% Compute Rp
parameters.Rp = mean(cellfun(@(x) max(x, [], 'omitnan'), sections), ...
                    'omitnan');

% Compute Rvt
parameters.Rvt = max(cellfun(@(x) abs(min(x, [], 'omitnan')), ...
                     sections), [], 'omitnan');

% Compute Rv
parameters.Rv = mean(cellfun(@(x) abs(min(x, [], 'omitnan')), ...
                     sections), 'omitnan');

% Compute Rzx
parameters.Rzx = max(cellfun(@(x) ...
                    max(x, [], 'omitnan') - min(x, [], 'omitnan'), ...
                    sections), [], 'omitnan');

% Compute Rz
parameters.Rz = mean(cellfun(@(x) ...
                    max(x, [], 'omitnan') - min(x, [], 'omitnan'), ...
                    sections), 'omitnan');

