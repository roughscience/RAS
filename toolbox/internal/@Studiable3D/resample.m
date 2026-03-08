function S = resample(S, targetSize)
% resample - Implement resample in Studiable3D instance
%
% Syntax
%
%     S = S.resample(targetSize)
%
% Description
%
%     Resample a Studiable3D instance to target size and update sampling
%     intervals.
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
%     A = Surface('Abrasion.sur');
%     Sresult = A.resample(512);
%
% Example 2
%
%     % Resample a Studiable3D instance
%     A = Surface('Abrasion.sur');
%     Sresult = A.resample([480, 640]);
%
% See also: Studiable3D, Surface, removeform
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/03/2025

arguments
    S Studiable3D
    targetSize double
end

% Get current size of the Studiable3D data
currentSize = [S.Ny S.Nx];

% Define target sizes for output
% Check if only one value was given for targetSize
if isscalar(targetSize)
    % Duplicate targetSize to rows and columns
    S.Ny = targetSize;
    S.Nx = targetSize;

% Check if a 2-element matrix was given for targetSize
elseif numel(targetSize) == 2
    % Apply targetSize to rows and columns
    S.Ny = targetSize(1);
    S.Nx = targetSize(2);

end

% Resample data
S.Z = imresize(S.Z, [S.Ny S.Nx]);

% Update sampling interval values
S.dx = S.dx .* currentSize(2) ./ S.Nx;
S.dy = S.dy .* currentSize(1) ./ S.Ny;
