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
    error("RAS:Autocorrelation:NonMeasuredPoints", ...
          "Cannot compute autocorrelation " ...
        + "due to presence of non-measured points.");
    
else
    % Else, compute autocorrelation

    % Remove mean plane
    S = S - mean(S.Z, "all");

    [Ny, Nx] = size(S.Z);
    paddedSize = 2 .^ nextpow2(2 .* [Ny Nx] - 1);
    
    % Go to frequency domain
    Z = fft2(S.Z, paddedSize(1), paddedSize(2));

    % Compute frequency autocorrelation
    Z = Z .* conj(Z);

    % Go back to spatial domain
    Z = ifft2(Z);

    % Center spectrum
    Z = fftshift(Z);
    
    % Center position, i.e., lag = 0
    padCenter = floor(paddedSize ./ 2) + 1;

    % Determine normalization value linked to overlapping elements
    % for each lag
    [paddedY, paddedX] = ndgrid(1:paddedSize(1), 1:paddedSize(2));
    overlapY = Ny - abs(paddedY - padCenter(1));
    overlapX = Nx - abs(paddedX - padCenter(2));
    overlapY(overlapY < 1) = NaN;
    overlapX(overlapX < 1) = NaN;
    overlapN = overlapY .* overlapX;

    % Normalize by the number of overlapping elements for each lag
    Z = Z ./ overlapN;
    
    % Normalize by the value at the center of the autocorrelated map
    % so that Z(centerY, centerX) = 1
    Z = Z ./ Z(padCenter(1), padCenter(2));

    % Remove extra padding used by FFT
    halfSize = floor([Ny Nx] ./ 2);
    idxRow = padCenter(1) - halfSize(1):padCenter(1) + halfSize(1);
    idxCol = padCenter(2) - halfSize(2):padCenter(2) + halfSize(2);
    Z = Z(idxRow, idxCol);

    % Get real values from complex matrix
    Z = real(Z);

    % Update Studiable3D instance
    S = S.update(Z);
    S.x0 = - (S.Nx - 1) .* S.dx ./ 2;
    S.y0 = - (S.Ny - 1) .* S.dy ./ 2;
    
end
