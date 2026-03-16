function S = autocorrelate(S)
% autocorrelate - Compute autocorrelation of a Studiable3D instance
%
% Syntax
%
%     S = S.autocorrelate()
%
% Description
%
%     autocorrelate computes autocorrelation of a Studiable3D instance
%     and store results in the same class as input.
%
% Input arguments
%
%     S     Studiable3D
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     S     Studiable3D
%
% Example 1
%
%     % Compute autocorrelation
%     S = S.autocorrelate();
%
% See also: Studiable3D, Surface
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 11/05/2025

arguments
    S Studiable3D
    
end

% Check if non-measured points exist
if any(isnan(S.Z))
    % If yes, autocorrelation fails
    error("Cannot compute autocorrelation " ...
        + "due to presence of non-measured points");
    
else
    % Else, compute autocorrelation
    
    % Go to frequency domain
    S.Z = fft2(S.Z);

    % Compute frequency autocorrelation
    S.Z = S.Z .* conj(S.Z);

    % Go back to spatial domain
    S.Z = ifft2(S.Z);

    % Center spectrum
    S.Z = fftshift(S.Z);

    % Get real values from complex matrix
    S.Z = real(S.Z);

    % Normalize
    S.Z = S.Z ./ max(S.Z, [], "all");

    % Z = S.Z;

    % remove mean
    % Z = Z - mean(Z(:));
    
    % [nx,ny] = size(Z);
    % 
    % % FFT autocorrelation
    % F = fft2(Z,2*nx,2*ny);
    % ACF = ifft2(F .* conj(F));
    % 
    % ACF = real(ACF);
    % 
    % % keep central part
    % ACF = ACF(1:nx,1:ny);
    % 
    % % unbiased normalization (number of overlapping points)
    % [X,Y] = meshgrid(0:ny-1,0:nx-1);
    % N = (nx - Y) .* (ny - X);
    % 
    % ACF = ACF ./ N;
    % 
    % % normalize by variance
    % ACF = ACF ./ var(Z(:));
    % 
    % % center
    % ACF = fftshift(ACF);
    % 
    % S.Z = ACF;

    % Z = S.Z - mean(S.Z(:));             % retirer la moyenne
    % [nx,ny] = size(Z);
    % F = fft2(Z);                         % FFT 2D
    % ACF = real(ifft2(F .* conj(F)));     % autocorrélation
    % ACF = fftshift(ACF);                 % centrer le pic
    % ACF = ACF / max(ACF(:));
    % S.Z = ACF;

    % [nx,ny] = size(S.Z);
    % wx = hann(nx); wy = hann(ny);
    % W = wx * wy.';                % fenêtre 2D
    % Z = S.Z .* W;                 % appliquer la fenêtre
    % 
    % %% 2️⃣ Calcul ACF via FFT
    % Z = Z - mean(Z(:));           % retirer moyenne
    % F = fft2(Z);
    % ACF = real(ifft2(F .* conj(F))); % autocorrélation
    % ACF = fftshift(ACF);             % centrer pic
    % S.Z = ACF / max(ACF(:));         % normalisation par maximum
    
end