function S = resample(S, targetSize)
% resample - Implement resample in Surface class
%
% Syntax
%
%     S = S.resample(targetSize)
%
% Description
%
%     Resample a Surface instance to target size and update sampling
%     intervals
%
% Input arguments
%
%     targetSize  Target number of pixels along row and columns
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     S     Surface object (Surface)
%
% Example 1
%
%     % Resample Surface instance
%     A = Surface('Abrasion.sur');
%     Sresult = A.resample(512);
%
% Example 2
%
%     % Resample Surface instance
%     A = Surface('Abrasion.sur');
%     Sresult = A.resample([480, 640]);
%
% See also: Surface, removeform
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/03/2025

% Get current size of the Surface data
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
