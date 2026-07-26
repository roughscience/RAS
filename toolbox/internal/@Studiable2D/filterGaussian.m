function [PLP, PHP] = filterGaussian(P, scales, options)
% filterGaussian - Apply gaussian filtering on a Studiable2D instance
% according to ISO 16610-21 standard
%
% Syntax
%
%     [PLP, PHP] = P.filterGaussian(scales)
%
% Description
%
%     filterGaussian applies a gaussian filter on a Studiable2D instance.
%     Multiple scales, i.e., cut-offs can be used. In that case, a Series
%     instance is returned.
%
% Input arguments
%
%     P                     Studiable2D
%     scales                double
%
% Parameter name/value pairs   {default}
% 
%     stringScalingFactor   double  Scaling factor for the scale string
%                                   added to the File properties of the
%                                   Studiable3D instance. Useful when
%                                   working with scales smaller that
%                                   Studiable2D instance lateral
%                                   resolution (dx)
%                                   {1}
%     collectOutput         logical If true, output instances PLP and PHP
%                                   are merged into a Series instance in
%                                   PLP. PHP is then empty.
%                                   Useful for automation.
%                                   {false}
%  
% Output
%
%     PLP                   Studiable2D
%                           or Series of Studiable2D if multiple scales are
%                           given
%                           or Series of Series if collectOutput is true
%     PHP                   Studiable2D
%                           or Series of Studiable2D if multiple scales are
%                           given
%                           or empty (double) if collectOutput is true
%
% Example 1
%
%     % Apply gaussian filter at scale 100 µm
%     PLP = P.filterGaussian(100);
%
% Example 2
%
%     % Apply gaussian filter at scales 100, 200 and 500 µm
%     % PLP are the low-pass filtered data while PHP are high-pass filtered
%     data
%     [PLP, PHP] = P.filterGaussian([100 200 500]);
%
% See also: Studiable2D, Profile, Series
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 26/07/2026

arguments
    P Studiable2D
    scales double {mustBeNonnegative, mustBeGreaterThan(scales, 0)}
    options.stringScalingFactor double ...
        {mustBeNonnegative, ...
        mustBeGreaterThan(options.stringScalingFactor, 0)} = 1
    options.collectOutput logical = 0

end

% Validate scales and remove scales outside of the scale range of the
% Studiable2D instance
scales = P.validateScale(scales);

% Determine lowest lateral resolutions
lowestResolution = P.dx;

% Convert resolution in kernel sizes 
kernelSizes = round(scales ./ lowestResolution);

for ii = 1:numel(kernelSizes)
    % If kernel size is even, add 1 so that kernel size is odd
    if mod(kernelSizes(ii), 2) == 0
        kernelSizes(ii) = kernelSizes(ii) + 1;

    end

end

% Determine number of scales to apply
nScales = numel(scales);

% Initialize first ouput argument
if nScales > 1
    % If multiple scales, output is a Series instance. Otherwise, output is
    % a Studiable2D instance
    PLP = Series();
    if nargout > 1 || options.collectOutput
        % Same if second output argument is asked or collectOuput options
        % is true
        PHP = Series();

    end

end

% Loop through scales
for ii = 1:nScales
    % Compute the low-pass filtered Studiable2D instance
    PLPtemp = filterGaussianISO16610(P, scales(ii));

    % Add prefix and suffix to Studiable2D instance File property
    % A scaling factor is applied to the scale to allowed scales smaller
    % than unit, e.g., nm scale with µm units
    scaleString = round(scales(ii) .* options.stringScalingFactor);
    scaleString = string(pad(num2str(scaleString), 9, "left", "0"));
    PLPtemp.File = "gaussian_" + PLPtemp.File + "_LP_" + scaleString;
    
    if nScales > 1
        % If multiple scales, add current Studiable2D instance to the
        % output Series
        PLP = PLP.push(PLPtemp);

    else
        % Otherwise, output is a Studiable2D instance
        PLP = PLPtemp;

    end
    
    if nargout > 1 || options.collectOutput
        % Compute high-pass filtered data is second output is asked or
        % collectOuput options is true
        PHPtemp = P - PLPtemp;

        % Add prefix and suffix to Studiable2D instance File property
        PHPtemp.File = "gaussian_" + PHPtemp.File + "_HP_" + scaleString;

        if nScales > 1
            % If multiple scales, add current Studiable2D instance to the
            % output Series
            PHP = PHP.push(PHPtemp);
            
        else
            % Otherwise, output is a Studiable2D instance
            PHP = PHPtemp;

        end

    end

end

% If collectOutput is true, gather output into a Series
if options.collectOutput

    % Add SLP to a new Series instance
    PLP = Series().push(PLP);

    % Add SHP to the new SLP Series
    PLP = PLP.push(PHP);

    % Make second output argument empty
    PHP = [];

end

end

%% Helper function
function P = filterGaussianISO16610(P, cutoff)
% Compute a Studiable2D instance filtered by a gaussian filter according to
% ISO 16610-21 standard
    
% Compute spatial sigma, i.e., sigma in µm
alpha = sqrt(log(2) ./ pi);
sigmaSpatial = (alpha .* cutoff) / sqrt(2 .* pi); 

% Convert spatial sigma in pixels
sigma = sigmaSpatial ./ P.dx;

% Define the gaussian filter size depending on sigma
filterSize = 2 .* ceil(3 .* sigma) + 1;

% Compute the filtered Studiable2D instance, i.e., low-pass filtered
% Surface
P.Z = imgaussfilt(P.Z, sigma, ...
                  "FilterSize", filterSize, ...
                  "Padding", "symmetric");

end
