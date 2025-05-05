function S = sinus(SG, amplitude, npeak)
% sinus - Generate a sinusoid Studiable3D instance
%
% Syntax
%
%     S = sinus(SG, amplitude, npeak)
%
% Description
%
%     sinus creates a Studiable3D instance filled with a sinusoid 3D
%     surface
%
% Input arguments
%
%     SG        SurfaceGenerator
%     amplitude Double
%     npeak     Double
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     S     Studiable3D instance (Studiable3D)
%
% Example 1
%
%     % Generate sinusoid Studiable3D instance
%     SG = SurfaceGenerator(512, 0.1);
%     S = SG.sinus(200, [3 5]);
%
% See also: Studiable3DGenerator, Studiable3D, Surface
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 05/05/2025

arguments
    SG Studiable3DGenerator
    amplitude (1,1) double
    npeak (:,1) double
end

% Parse number of peaks
nPeakDimension = numel(npeak);
switch nPeakDimension
    case 1
        k = [npeak npeak];
    case 2
        k = [npeak(1) npeak(2)];
    otherwise
                    error("Number of elements in npeak input " ...
                        + "argument must be 1 or 2.")

end

% Prepare peak dimensions for simulation
k = k .* 2;

% Configure generative function
f = @(x,y) amplitude ./ 2 .* sin(k(1) * y).* sin(k(2) * x);

% Configure domain
domain = [0, pi, 0, pi];

% Create Studiable3D instance
S = SG.custom(f, domain);

% Add File properties to Studiable3Dinstance
S.File = "SINUS_" + amplitude + "_" + (k(1) ./ 2) + "_" + (k(2) ./ 2);

end