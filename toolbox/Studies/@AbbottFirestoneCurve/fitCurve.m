function AFC = fitCurve(AFC, S)
% fitCurve - Fit data of the Abbott-Firestone curve
%
% Syntax
%
%     AFC = fitCurve(AFC, S)
%
% Description
%
%     fitCurve fits data of the of the Abbott-Firestone curve to provide
%     useful values for the computation of functional parameters from the
%     ISO 25 178-2 standard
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
%     AFC = AFC.fitCurve(S);
%
% See also: AbbottFirestoneCurve, getMaterialCurve, Studiable3D, Surface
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

% Compute material curve from Studiable3D instance
AFC = AFC.getMaterialCurve(S);

% Create a fitting function to obtain Smc values
ftype = fittype('smoothingspline');
AFC.fitSmc = fit(AFC.materialRatio.', AFC.heights.', ftype);

% Fit data inside the equivalenceLineWidth region of the material curve
ftype = fittype('poly1');
mask = AFC.materialRatio >= (100 - AFC.equivalenceLineWidth) ./ 2 ...
    & AFC.materialRatio <= 100 - ((100 - AFC.equivalenceLineWidth) ./ 2);
fitSmc2 = fit(AFC.materialRatio(mask).', AFC.heights(mask).', ftype);

% Compute useful values for the computation of functional parameters from
% the ISO 25 178-2 standard
AFC.slope = fitSmc2.p1;
AFC.intercept = fitSmc2.p2;
AFC.yupper = fitSmc2(0);
AFC.ylower = fitSmc2(100);

% Create a fitting function to obtain Smr values
ftype = fittype('smoothingspline');
AFC.fitSmr = fit(AFC.heights.', AFC.materialRatio.', ftype);

