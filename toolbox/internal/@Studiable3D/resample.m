function S = resample(S, targetSize)
% resample - Resample a Studiable3D instance
%
% Syntax
%
%     S = S.resample(targetSize)
%
% Description
%
%     Resample resamples a Studiable3D instance to target size and
%     updates sampling intervals.
%
% Input arguments
%
%     targetSize  double Target number of pixels along row and columns
%                        (1 or 2-element array)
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
%     % Resample a Studiable3D instance
%     S = Surface("Abrasion.sur");
%     S = S.resample(512);
%
% Example 2
%
%     % Resample a Studiable3D instance
%     S = Surface("Abrasion.sur");
%     S = S.resample([480 640]);
%
% See also: Studiable3D, Surface, removeForm
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/03/2025

arguments
    S Studiable3D
    targetSize double {mustBePositive, mustBeInteger}

end

% Get current size of the Studiable3D data
currentSize = [S.Ny S.Nx];

% Define target sizes for output
% Check if only one value was given for targetSize
if isscalar(targetSize)
    % Duplicate targetSize to rows and columns
    S.Ny = targetSize;
    S.Nx = targetSize;

% Check if a 2-element array was given for targetSize
elseif numel(targetSize) == 2
    % Apply targetSize to rows and columns
    S.Ny = targetSize(1);
    S.Nx = targetSize(2);

else
    % Raise error the targetSize array does not contain 1 or 2 elements
    error("RAS:Resample:InvalidTargetSize", ...
          "The targetSize input argument must be a 1 or 2-element array.");

end

% Resample data
S.Z = imresize(S.Z, [S.Ny S.Nx]);

% Update sampling interval values
S.dx = S.dx .* currentSize(2) ./ S.Nx;
S.dy = S.dy .* currentSize(1) ./ S.Ny;
