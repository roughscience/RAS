function AFC = getMaterialCurve(AFC, S)
% getMaterialCurve - Compute the Abbott-Firestone curve
%
% Syntax
%
%     AFC = getMaterialCurve(AFC, S)
%
% Description
%
%     getMaterialCurve compute values of the Abbott-Firestone curve
%
% Input arguments
%
%     AFC   AbbottFirestoneCurve
%     S     Studiable3D
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     AFC      AbbottFirestoneCurve instance (AbbottFirestoneCurve)
%
% Example 1
%
%     % Create an AbbottFirestone instance from a Surface instance
%     S = Surface('Abrasion.sur');
%     AFC = AbbottFirestoneCurve(S);
%     AFC = AFC.getMaterialCurve(S);
%
% See also: AbbottFirestoneCurve, fitCurve, Studiable3D, Surface
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 11/05/2025

arguments
    AFC AbbottFirestoneCurve
    S Studiable3D
end

% Compute histogram values of the Z field of a Studiable3D instance
[histogramValues, heights] = histcounts(S.Z, AFC.binsNumber);

% Sort histogram values in decreasing heights order
histogramValues = histogramValues(end:-1:1);
AFC.heights = heights(end:-1:1);

% Add one element to get the same size as heights
materialRatio = [1, cumsum(histogramValues)];

% Rescale material ratio data from 0 to 100
AFC.materialRatio = materialRatio ./ max(materialRatio) .* 100;

end