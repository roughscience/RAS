function parameters = functionalParameters(S, options)
% functionalParameters - Compute functional parameters of a
% Studiable3D instance
%
% Syntax
%
%     parameters = ISO25178.functionalParameters(S, options)
%
% Description
%
%     functionalParameters computes roughness functional parameters
%     according to ISO 25 178-2 and stores results in a structure.
%
% Input arguments {default}
%
%     S             Studiable3D
%
% Parameter name/value pairs   {default}
%
%     binsNumber           double Number of bins of the height values
%                                 histogram (Integer)
%                                 {10000}
%     equivalenceLineWidth double Width of the equivalence line defined
%                                 in the ISO 25 178-2 standard
%                                 {40}
%     p                    double Percentage indicating peak limit defined
%                                 in the ISO 25 178-2 standard
%                                 {10}
%     q                    double Percentage indicating valley limit
%                                 defined in the ISO 25 178-2 standard
%                                 {80}
%     pVm                  double Percentage indicating peak limit defined
%                                 for the calculation of the Vm parameter
%                                 {10}
%     pVv                  double Percentage indicating peak limit defined
%                                 for the calculation of the Vv parameter
%                                 {10}
% 
% Output
%
%     parameters    structure
%
% Example 1
%
%     % Compute roughness functional parameters
%     result = ISO25178.functionalParameters(S);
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
    options.binsNumber (1,1) double {mustBeInteger} = 10000
    options.equivalenceLineWidth double = 40 % Default value according to
                                             % ISO 25 178-2
    options.p (1,1) double = 10 % Default value according to ISO 25 178-2
    options.q (1,1) double = 80 % Default value according to ISO 25 178-2
    options.pVm (1,1) double = 10
    options.pVv (1,1) double = 10

end

%% First step: compute material curve
% Compute histogram values of the Z field of a Studiable3D instance
[histogramValues, heights] = histcounts(S.Z, options.binsNumber);

% Sort histogram values in decreasing heights order
histogramValues = histogramValues(end:-1:1);
heights = heights(end:-1:1);

% Add one element to get the same size as heights
materialRatio = [1, cumsum(histogramValues)];

% Rescale material ratio data from 0 to 100
materialRatio = materialRatio ./ max(materialRatio) .* 100;

%% Second step: compute functional parameters
% Consolidate material ratio data to avoid duplicates
materialRatioDeleteMask = histogramValues == 0;
heightsConsolidated = heights;
heightsConsolidated(materialRatioDeleteMask) = [];
heightsConsolidated(1) = [];
materialRatioConsolidated = materialRatio;
materialRatioConsolidated(materialRatioDeleteMask) = [];
materialRatioConsolidated(1) = [];

% Search for core region
mask60 = materialRatioConsolidated <= 100 - options.equivalenceLineWidth;
materialRatioConsolidatedSub = materialRatioConsolidated(mask60);
heightsConsolidatedSub = heightsConsolidated(mask60);

% Interpolate the end value of the core region of the material ratio curve
fitSmcCoreRegion = interp1(materialRatioConsolidated.', ...
                           heightsConsolidated.' , ...
                           materialRatioConsolidatedSub.' ...
                           + options.equivalenceLineWidth, ...
                           "spline");

% Compute local slopes
slopeFit = (fitSmcCoreRegion - heightsConsolidatedSub.') ...
           ./ options.equivalenceLineWidth;

% Find indexes of the core region of the material ratio curve
[~, beginIndex] = max(slopeFit);
endIndex = Math.argClosest(materialRatioConsolidated, ...
    materialRatioConsolidated(beginIndex) + options.equivalenceLineWidth);

% Define mask to keep core region of the material ratio curve
maskSlopeRegion = beginIndex:endIndex;

% Perform a linear fit on core height values
fitSmc2 = polyfit(materialRatioConsolidated(maskSlopeRegion).', ...
                  heightsConsolidated(maskSlopeRegion).', 1);

% Define query points at the edges of the linear fit
xUpper = 0;
xLower = 100;

% Compute height values at query points
fitVal = polyval(fitSmc2, [xUpper xLower]);
yUpper = fitVal(1);
yLower = fitVal(2);

% Compute Sk
parameters.Sk = yUpper - yLower;

% Define query points for interpolation
c = max(heights) - 1;
queryPoints = [c yUpper yLower];

% Perform interpolation at query points using spline
fitSmr = interp1(heights.', materialRatio.', queryPoints, "spline");

% Compute Smr
parameters.Smr = fitSmr(1);

% Compute Smrk1
parameters.Smrk1 = fitSmr(2);

% Compute Smrk2
parameters.Smrk2 = fitSmr(3);

% Define query points for interpolation
queryPoints = [options.p options.q 10 90 options.pVm options.pVv];

% Perform interpolation at query points using spline
fitSmc = interp1(materialRatioConsolidated.', heightsConsolidated.' , ...
    queryPoints, "spline");

% Compute Smc at material ratio p
parameters.Smc = fitSmc(1);

% Compute Sdc between material ratio p = 10 and material ratio q = 90
parameters.Sdc = fitSmc(3) - fitSmc(4);

% Compute Vm
idx = Math.argClosest(heights, fitSmc(5));
parameters.Vm = abs(trapz(heights(1:idx), ....
    materialRatio(1:idx)) / 100);

% Compute Vv
idx = Math.argClosest(heights, fitSmc(6));
parameters.Vv = abs(trapz(heights(idx:end), ...
    100 - materialRatio(idx:end)) / 100);

% Compute Vmp
idx = Math.argClosest(heights, parameters.Smc);
parameters.Vmp = abs(trapz(heights(1:idx), ....
    materialRatio(1:idx)) / 100);

% Compute Vmc
idx = Math.argClosest(heights, fitSmc(2));
parameters.Vmc = abs(trapz(heights(1:idx), ...
    materialRatio(1:idx)) / 100) - parameters.Vmp;

% Compute Vvv
idx = Math.argClosest(heights, fitSmc(2));
parameters.Vvv = abs(trapz(heights(idx:end), ...
    100 - materialRatio(idx:end)) / 100);

% Compute Vvc
idx = Math.argClosest(heights, parameters.Smc);
parameters.Vvc = abs(trapz(heights(idx:end), ...
    100 - materialRatio(idx:end)) / 100) - parameters.Vvv;

% Compute Spk
% Get the closest height value from yUpper
idx = Math.argClosest(heights, yUpper);
% Compute area
A1 = abs(trapz(heights(1:idx), materialRatio(1:idx)));
parameters.Spk = 2 * A1 / parameters.Smrk1;

% Compute Svk
% Get the closest height value from yLower
idx = Math.argClosest(heights, yLower);
% Compute area
A2 = abs(trapz(heights(idx-1:end), ...
    100 - materialRatio(idx-1:end)));
parameters.Svk = 2 * A2 / (100 - parameters.Smrk2);

% Compute Sak1
parameters.Sak1 = 0.5 .* parameters.Spk .* parameters.Smrk1 ./ 100;

% Compute Sak2
parameters.Sak2 = 0.5 .* parameters.Svk .* (100 - parameters.Smrk2) ./ 100;

% Compute Spkx
parameters.Spkx = max(heights) - yUpper;

% Compute Svkx
parameters.Svkx = yLower - min(heights);
