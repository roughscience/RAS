function S = autocorrelation(S)
% autocorrelation - Compute autocorrelation of a Studiable3D instance
%
% Syntax
%
%     S = autocorrelation(S)
%
% Description
%
%     autocorrelation computes autocorrelation of a Studiable3D instance
%     and store results in the same class as input
%
% Input arguments
%
%     S     Studiable3D instance (Studiable3D)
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
%     % Compute autocorrelation
%     S = S.autocorrelation();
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
if isnan(S.Z)
    % If yes, autocorrelation fails
    error("Cannot compute autocorrelation " ...
        + "due to presence of non-measured points");
    
else
    % Else, compute autocorrelation
    
    % Determine number of points in Studiable3D instance
    totalPoints = S.Ny .* S.Nx;
    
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
    S.Z = S.Z ./ totalPoints;
    
end