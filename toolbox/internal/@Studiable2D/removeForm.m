function [P, Pform, formCoeff] = removeForm(P, order)
% removeForm - Remove form from Studiable2D instance
%
% Syntax
%
%     [P, Pform, formCoeff] = P.removeForm(order)
%
% Description
%
%     removeForm removes the form of a Studiable2D instance. Form is also
%     calculated if second output argument is asked. Regression
%     coefficients from form can be obtained if third output argument is
%     asked.
%
% Input arguments
%
%     P      Studiable2D instance (Studiable2D)
%     order  Regression order of the Surface form
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     P         Studiable2D instance (Studiable2D)
%     Sform     Studiable2D instance (Studiable2D)
%     formCoeff double
%
% Example 1
%
%     % Remove third order form from Profile instance
%     P = Profile("skin.pro");
%     P2 = P.removeForm(3);
%
% Example 2
%
%     % Remove third order form from Profile instance and get form
%     P = Profile("skin.pro");
%     [P2, P2form, fitcoeff] = P.removeForm(3);
%
% See also: Studiable2D, Profile
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 16/11/2025

arguments
    P Studiable2D
    order {mustBeGreaterThanOrEqual(order, 1), ...
        mustBeLessThanOrEqual(order, 9), mustBeInteger} = 1

end

% Deactivate warning as non-measured points can be present (NaN)
if any(isnan(P.Z), 'all')
    warning('off', 'curvefit:prepareFittingData:removingNaNAndInf');

end

% Create a vector grid
xx = linspace(0, P.dx * (P.Nx - 1), P.Nx)';
[X, Z] = prepareCurveData(xx, P.Z);

% Select fit type depending on order input
switch order
    case 1
        ft = fittype('poly1');
    case 2
        ft = fittype('poly2');
    case 3
        ft = fittype('poly3');
    case 4
        ft = fittype('poly4');
    case 5
        ft = fittype('poly5');
    case 6
        ft = fittype('poly6');
    case 7
        ft = fittype('poly7');
    case 8
        ft = fittype('poly8');
    case 9
        ft = fittype('poly9');
end

% Fit model to data
curveFit = fit(X, Z, ft);

% Generate form Studiable2D instance
Pform = P;
Pform.Z = curveFit(xx);

% Remove form from original Surface instance
P = P - Pform;

% Get form regression coefficients
if nargout >= 3
    formCoeff = coeffvalues(curveFit);
end

% Reactivate warning as non-measured points can be present (NaN)
if any(isnan(P.Z), 'all')
    warning('on', 'curvefit:prepareFittingData:removingNaNAndInf');

end