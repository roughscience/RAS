function results = roughnessparameters(S)
% roughnessparameters - Compute roughness parameters of a Surface instance
%
% Syntax
%
%     results = roughnessparameters(S)
%
% Description
%
%     roughnessparameters computes roughness parameters according to
%     ISO 25 178-2 and stores results in a table
%
% Input arguments
%
%     S     Surface object (Surface)
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     results     table
%
% Example 1
%
%     % Compute roughness parameters
%     result = S.roughnessparameters();
%
% See also: Surface
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 31/03/2025

arguments
    S Surface
end

% Initialize result table
results = table;

% Compute Sa
results.Sa = mean(mean(abs(S.Z), 'omitnan'), 'omitnan');

% Compute Sp
results.Sp = abs(max(max(S.Z, [], 'omitnan'), [], 'omitnan'));

% Compute Sv
results.Sv = abs(min(min(S.Z, [], 'omitnan'), [], 'omitnan'));

% Compute Sz
results.Sz = results.Sp + results.Sv;

% Compute Sq
results.Sq = sqrt(sum(sum(S.Z .* S.Z, 'omitnan'), 'omitnan') ...
               ./ numel(find(~isnan(S.Z))));

% Compute Ssk
results.Ssk = sum(sum(S.Z .* S.Z .* S.Z, 'omitnan'), 'omitnan') ...
                ./ (numel(find(~isnan(S.Z))) .* results.Sq .^3);

% Compute Sku
results.Sku = sum(sum(S.Z .* S.Z .* S.Z .* S.Z , 'omitnan'), ...
    'omitnan') ./ (numel(find(~isnan(S.Z))) .* results.Sq .^ 4);

% Check if there are non-measured points
if isnan(S.Z)
    % If yes, Sdq, Sdr and Ssc cannot be computed
    results.Sdq = NaN;
    results.Sdr = NaN;
    % results.Ssc = Nan;

else
    % If no, do calculations
    % Compute gradients
    [Gdx, Gdy] = gradient(S.Z, S.dy, S.dx);

    % Compute Sdq
    results.Sdq = sqrt(sqrt(mean(mean(Gdx .^ 2 + Gdy .^ 2, ...
        'omitnan'), 'omitnan')));

    % Compute Sdr
    results.Sdr = 100 * mean(mean(sqrt(1 + Gdx .^ 2 + Gdy .^ 2) - 1, ...
        'omitnan'), 'omitnan');
    
    % Cdx = gradient(Gdx, obj.dy, obj.dx);
    % Cdy = gradient(Gdy, obj.dy, obj.dx);
    
end

% Compute Sal and Str
[results.Sal, results.Str] = ISO25178.correlationparameters(...
                             S.autocorrelation);
