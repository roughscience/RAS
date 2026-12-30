function S = autocorrelate(S, options)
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
%     S           Studiable3D
%
% Parameter name/value pairs   {default}
% 
%     Precision   string            Precision used during the FFT. Must be
%                                   either "double" or "single"
%                                   {"double"}
%  
% Output
%
%     S           Studiable3D
%
% Example 1
%
%     % Compute autocorrelation
%     S = S.autocorrelate();
%
% Example 2
%
%     % Compute autocorrelation using single precision (32-bit float) for
%     % the FFT
%     S = S.autocorrelate(Precision = "single");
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
    options.Precision (1,1) ...
        {mustBeMember(options.Precision, ["double", "single"])} = "double"
    
end

% Check if non-measured points exist in the Studiable3D instance
if any(isnan(S.Z), "all")
    % If yes, autocorrelation fails
    error("RAS:Autocorrelation:NonMeasuredPoints", ...
          "Cannot compute autocorrelation " ...
        + "due to presence of non-measured points.");
    
else
    % Else, compute autocorrelation

    % Remove mean plane
    S = S - mean(S.Z, "all");

    % Get the size of the Studiable3D instance
    [Ny, Nx] = size(S.Z);

    % To get a linear autocorrelation, zero-padding size must be
    % at least 2 * size - 1
    % Otherwise, the ftt returns a circular autocorrelation, which is not
    % desired
    paddedSize = 2 .* [Ny Nx] - 1;
    
    % Convert to single precision (32-bit float) depending on
    % the Precision input argument value
    if options.Precision == "double"
        Z = S.Z;

    elseif options.Precision == "single"
        Z = single(S.Z);

    end

    % Go to frequency domain
    Z = fft2(Z, paddedSize(1), paddedSize(2));

    % Compute frequency autocorrelation
    Z = Z .* conj(Z);

    % Go back to spatial domain
    Z = ifft2(Z, "symmetric");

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
    
    % Get the value at the center of the autocorrelation
    centerValue = Z(padCenter(1), padCenter(2));

    % Remove extra padding used by FFT
    halfSize = floor([Ny Nx] ./ 2);
    idxRow = padCenter(1) - halfSize(1):padCenter(1) + halfSize(1);
    idxCol = padCenter(2) - halfSize(2):padCenter(2) + halfSize(2);
    Z = Z(idxRow, idxCol);

    % Normalize by the value at the center of the auto-correlated map
    % so that Z(centerY, centerX) = 1
    Z = Z ./ centerValue;

    % Update Studiable3D instance
    S = S.update(Z);
    S.x0 = - (S.Nx - 1) .* S.dx ./ 2;
    S.y0 = - (S.Ny - 1) .* S.dy ./ 2;
    
end
