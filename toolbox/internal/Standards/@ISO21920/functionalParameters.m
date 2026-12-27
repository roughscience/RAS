function parameters = functionalParameters(P, options)
% functionalParameters - Compute functional parameters of a
% Studiable2D instance
%
% Syntax
%
%     parameters = ISO21920.functionalParameters(P, options)
%
% Description
%
%     functionalParameters computes roughness functional parameters of a
%     Profile instance according to ISO 21920-2 and stores results in
%     a structure.
%
% Input arguments {default}
%
%     P             Studiable2D
%
% Parameter name/value pairs   {default}
%
%     binsNumber           double Number of bins of the height values
%                                 histogram (Integer)
%                                 {10000}
%     equivalenceLineWidth double Width of the equivalence line defined
%                                 in the ISO ISO 21920-2 standard
%                                 {40}
%     p                    double Percentage indicating peak limit defined
%                                 in the ISO ISO 21920-2 standard
%                                 {10}
%     q                    double Percentage indicating valley limit
%                                 defined in the ISO 21920-2 standard
%                                 {80}
%     pRvm                 double Percentage indicating peak limit defined
%                                 for the calculation of the Rvm parameter
%                                 {10}
%     pRvv                 double Percentage indicating peak limit defined
%                                 for the calculation of the Rvv parameter
%                                 {10}
% 
% Output
%
%     parameters    structure
%
% Example 1
%
%     % Compute roughness functional parameters of a Profile instance
%     result = ISO 21920.functionalParameters(P);
%
% See also: ISO21920, Profile, fieldParameters
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 26/12/2025

arguments
    P Studiable2D
    options.binsNumber (1,1) double {mustBeInteger} = 10000
    options.equivalenceLineWidth double = 40 % Default value according to
                                             % ISO 25 178-2
    options.p (1,1) double = 10 % Default value according to ISO 25 178-2
    options.q (1,1) double = 80 % Default value according to ISO 25 178-2
    options.pRvm (1,1) double = 10
    options.pRvv (1,1) double = 10

end

%% First step: compute material curve
% Compute histogram values of the Z field of a Studiable2D instance
[histogramValues, heights] = histcounts(P.Z, options.binsNumber);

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
fitRmcCoreRegion = interp1(materialRatioConsolidated.', ...
                           heightsConsolidated.' , ...
                           materialRatioConsolidatedSub.' ...
                           + options.equivalenceLineWidth, ...
                           "spline");

% Compute local slopes
slopeFit = (fitRmcCoreRegion - heightsConsolidatedSub.') ...
           ./ options.equivalenceLineWidth;

% Find indexes of the core region of the material ratio curve
[~, beginIndex] = max(slopeFit);
endIndex = Math.argClosest(materialRatioConsolidated, ...
    materialRatioConsolidated(beginIndex) + options.equivalenceLineWidth);

% Define mask to keep core region of the material ratio curve
maskSlopeRegion = beginIndex:endIndex;

% Perform a linear fit on core height values
fitRmc2 = polyfit(materialRatioConsolidated(maskSlopeRegion).', ...
                  heightsConsolidated(maskSlopeRegion).', 1);

% Define query points at the edges of the linear fit
xUpper = 0;
xLower = 100;

% Compute height values at query points
fitVal = polyval(fitRmc2, [xUpper xLower]);
yUpper = fitVal(1);
yLower = fitVal(2);

% Compute Rk
parameters.Rk = yUpper - yLower;

% Define query points for interpolation
c = max(heights) - 1;
queryPoints = [c yUpper yLower];

% Perform interpolation at query points using spline
fitRmr = interp1(heights.', materialRatio.', queryPoints, "spline");

% Compute Rmr
parameters.Rmr = fitRmr(1);

% Compute Rmrk1
parameters.Rmrk1 = fitRmr(2);

% Compute Rmrk2
parameters.Rmrk2 = fitRmr(3);

% Define query points for interpolation
queryPoints = [options.p options.q 20 80 options.pRvm options.pRvv];

% Perform interpolation at query points using spline
fitRmc = interp1(materialRatioConsolidated.', heightsConsolidated.' , ...
    queryPoints, "spline");

% Compute Rmc at material ratio p = 20 %
% Note: p is different between ISO 21 920-2 and ISO 25 178-2 standards
parameters.Rmc = fitRmc(3);

% Compute Rdc between material ratio p = 20 % and material ratio q = 80 %
% Note: p is different between ISO 21 920-2 and ISO 25 178-2 standards
parameters.Rdc = fitRmc(3) - fitRmc(4);

% Compute Rvm
idx = Math.argClosest(heights, fitRmc(5));
parameters.Rvm = abs(trapz(heights(1:idx), ....
    materialRatio(1:idx)) / 100);

% Compute Rvv
idx = Math.argClosest(heights, fitRmc(6));
parameters.Rvv = abs(trapz(heights(idx:end), ...
    100 - materialRatio(idx:end)) / 100);

% Compute Rvmp
idx = Math.argClosest(heights, fitRmc(1));
parameters.Rvmp = abs(trapz(heights(1:idx), ....
    materialRatio(1:idx)) / 100);

% Compute Rvmc
idx = Math.argClosest(heights, fitRmc(2));
parameters.Rvmc = abs(trapz(heights(1:idx), ...
    materialRatio(1:idx)) / 100) - parameters.Rvmp;

% Compute Rvvv
idx = Math.argClosest(heights, fitRmc(2));
parameters.Rvvv = abs(trapz(heights(idx:end), ...
    100 - materialRatio(idx:end)) / 100);

% Compute Rvvc
idx = Math.argClosest(heights, fitRmc(1));
parameters.Rvvc = abs(trapz(heights(idx:end), ...
    100 - materialRatio(idx:end)) / 100) - parameters.Rvvv;

% Compute Rpk
% Get the closest height value from yUpper
idx = Math.argClosest(heights, yUpper);
% Compute area
A1 = abs(trapz(heights(1:idx), materialRatio(1:idx)));
parameters.Rpk = 2 * A1 / parameters.Rmrk1;

% Compute Rvk
% Get the closest height value from yLower
idx = Math.argClosest(heights, yLower);
% Compute area
A2 = abs(trapz(heights(idx-1:end), ...
    100 - materialRatio(idx-1:end)));
parameters.Rvk = 2 * A2 / (100 - parameters.Rmrk2);

% Compute Rak1
parameters.Rak1 = 0.5 .* parameters.Rpk .* parameters.Rmrk1 ./ 100;

% Compute Rak2
parameters.Rak2 = 0.5 .* parameters.Rvk .* (100 - parameters.Rmrk2) ./ 100;

% Compute Rpkx
parameters.Rpkx = max(heights) - yUpper;

% Compute Rvkx
parameters.Rvkx = yLower - min(heights);
