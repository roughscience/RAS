function parameters = heightparameters(P, options)
% heightparameters - Compute height parameters of a Studiable2D instance
%
% Syntax
%
%     parameters = heightparameters(P, options)
%
% Description
%
%     heightparameters computes roughness height parameters according to
%     ISO 21 920-2 and stores results in a structure
%
% Input arguments
%
%     P                         Studiable2D instance (Studiable2D)
%     evaluationSectionNumber   Integer (default = 5)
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
%     result = ISO21920.heightparameters(S);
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

