function [S, Sform, formCoeff] = removeForm(S, order)
% removeForm - Remove form from Studiable3D instance
%
% Syntax
%
%     [S, Sform, planeCoeff] = removeform(S, order)
%
% Description
%
%     removeForm removes the form of a Studiable3D instance. Form is also
%     calculated if second output argument is asked. Regression
%     coefficients from form can be obtained if third output argument is
%     asked.
%
% Input arguments
%
%     S      Studiable3D instance (Studiable3D)
%     order  Regression order of the Surface form
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     S         Studiable3D instance (Studiable3D)
%     Sform     Studiable3D instance (Studiable3D)
%     formCoeff double
%
% Example 1
%
%     % Remove third order form from Surface instance
%     S = Surface("Abrasion.sur");
%     S2 = S.removeForm(3);
%
% Example 2
%
%     % Remove third order form from Surface instance and get form
%     S = Surface("Abrasion.sur");
%     [S2, S2form, fitcoeff] = S.removeForm(3);
%
% See also: Studiable3D, Surface
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 29/03/2025

arguments
    S Studiable3D
    order {mustBeGreaterThanOrEqual(order, 0), ...
        mustBeLessThanOrEqual(order, 5), mustBeInteger} = 1

end

% Deactivate warning as non-measured points can be present (NaN)
if any(isnan(S.Z), "all")
    warning("off", "curvefit:prepareFittingData:removingNaNAndInf");
    
end

% Create a mesh grid
xx = linspace(0, S.dx * (S.Nx - 1), S.Nx)';
yy = linspace(0, S.dy * (S.Ny - 1), S.Ny)';
[X, Y, Z] = prepareSurfaceData(xx, yy, S.Z);

% Select fit type depending on order input
switch order
    case 0
        ft = fittype("poly00");
    case 1
        ft = fittype("poly11");
    case 2
        ft = fittype("poly22");
    case 3
        ft = fittype("poly33");
    case 4
        ft = fittype("poly44");
    case 5
        ft = fittype("poly55");
end

% Fit model to data
planeFit = fit([X, Y], Z, ft);

% Generate form Surface instance
[XX, YY] = meshgrid(xx, yy);
Sform = S;
Sform.Z = planeFit(XX, YY);

% Remove form from original Surface instance
S = S - Sform;

% Get form regression coefficients
if nargout >= 3
    formCoeff = coeffvalues(planeFit);
end

% Reactivate warning as non-measured points can be present (NaN)
if any(isnan(S.Z), "all")
    warning("on", "curvefit:prepareFittingData:removingNaNAndInf");

end