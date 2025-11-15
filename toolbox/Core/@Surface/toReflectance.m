function R = toReflectance(S, angles, D)
% toReflectance - Compute a Reflectance instance from a Surface instance
%
% Syntax
%
%     R = S.toReflectance(angles, D) 
%
% Description
%
%     toReflectance computes a Reflectance instance from a Surface
%     instance. If multiple set of angles and D are provided, toReflectance
%     returns a Series instance containing the generated Reflectance
%     instances
%
% Input arguments
%
%     S       Surface instance (Surface)
%     angles  Double
%     D       Double
%
% Parameter name/value pairs   {default}
%
%     None
%
% Output
%
%     R      Reflectance instance (Reflectance) or Series instance (Series)
%
% Example 1
%
%     % Compute a single Reflectance instance from a Surface instance
%     S = Surface("Abrasion.sur");
%     R = S.toReflectance([0 90 0 0]);
%
% Example 2
%
%     % Compute a Series instance from a Surface instance
%     S = Surface("Abrasion.sur");
%     RAngles = [0 90 0 90; 0 90 0 0];
%     RDs = [18 25]
%     R = S.toReflectance(RAngles, RDs);
%
% See also: Reflectance, Surface
%
% References:
%
%     None
%
% Author: R. Guibert
% Date: 11/05/2025

arguments
    S Surface
    angles (:,4) double = [0 90 0 0]
    D (:,1) double = 18
end

% Get input size
sizeAngles = size(angles);
sizeD = size(D);

% Check if inputs first dimension has the same number of element
if sizeAngles(1) ~= sizeD(1)
    % Raise error if false
    error("First dimensions of angles and D arguments should be equal");
    
end

% Replace non-measured points by 0
S.Z(isnan(S.Z)) = 0;

% Compute surface normals
[Nx, Ny, Nz] = surfnorm(S.Z);

% Create Series if inputs first dimension is higher than 1
if sizeAngles(1) > 1
    R = Series();

end
    
for ii=1:sizeAngles(1)

    % Create Reflectance instance
    Rtemp = Reflectance([S.Ny, S.Nx]);

    Rtemp.D = D(ii);
    Rtemp.spread = 2^Rtemp.D ./ 2^20;
    Rtemp.Nx = S.Nx;
    Rtemp.dx = S.dx;
    Rtemp.Xunit = S.Xunit;
    Rtemp.Ny = S.Ny;
    Rtemp.dy = S.dy;
    Rtemp.Yunit = S.Yunit;
    Rtemp.dz = S.dz;
    Rtemp.NMPpercent = 0;
    Rtemp.Zunit = "GL";
    Rtemp.Stheta = angles(ii, 1);
    Rtemp.Sphi = angles(ii, 2);
    Rtemp.Vtheta = angles(ii, 3);
    Rtemp.Vphi = angles(ii, 4);

    % Add angles to the File field of the Reflectance instance
    Rtemp.File = S.File ...
        + "_" + pad(num2str(Rtemp.Stheta), 3, "left", "0") ...
        + "_" + pad(num2str(Rtemp.Sphi), 3, "left", "0") ...
        + "_" + pad(num2str(Rtemp.Vtheta), 3, "left", "0") ...
        + "_" + pad(num2str(Rtemp.Sphi), 3, "left", "0");

    % Compute reflectance map from surface normals
    % and source and view angles
    Rtemp.Z = specular(Nx, Ny, Nz, [Rtemp.Stheta Rtemp.Sphi], ...
        [Rtemp.Vtheta Rtemp.Vphi], Rtemp.spread);

    if sizeAngles(1) > 1
        % Add Rtemp to Series
        R = R.push(Rtemp);

    end

end

if sizeAngles(1) == 1
    % Rtemp is now output
    R = Rtemp;

end

