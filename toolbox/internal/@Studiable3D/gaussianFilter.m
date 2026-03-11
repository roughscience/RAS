function [SLP, SHP] = gaussianFilter(S, scales, options)
% gaussianFilter - Apply gaussian filtering to Studiable3D instance
%
% Syntax
%
%     [SLP, SHP] = S.gaussianFilter(scales)
%
% Description
%
%     gaussianFilter applies a gaussian filter to a Studiable3D instance.
%     Multiple scales, i.e., cut-offs can be used. In that case, a Series
%     instance is returned.
%
% Input arguments
%
%     S                     Studiable3D
%     scales                double
%
% Parameter name/value pairs   {default}
% 
%     stringScalingFactor   double  Scaling factor for the scale string
%                                   added to the File properties of the
%                                   Studiable3D instance. Useful when
%                                   working with scales smaller that
%                                   Studiable3D instance lateral
%                                   resolutions (dx, dy)
%                                   {1}
%     collectOutput         logical If true, output instances SLP and SHP
%                                   are merged into a Series instance in
%                                   SLP. SHP is then empty.
%                                   Useful for automation.
%                                   {false}
%  
% Output
%
%     SLP                   Studiable3D
%                           or Series of Studiable3D if multiple scales are
%                           given
%                           or Series of Series if collectOutput is true
%     SHP                   Studiable3D
%                           or Series of Studiable3D if multiple scales are
%                           given
%                           or empty (double) if collectOutput is true
%
% Example 1
%
%     % Apply gaussian filter at scale 100 µm
%     SLP = S.gaussianFilter(100);
%
% Example 2
%
%     % Apply gaussian filter at scales 100, 200 and 500 µm
%     % SLP are the low-pass filtered data while SHP are high-pass filtered
%     data
%     [SLP, SHP] = S.gaussianFilter([100 200 500]);
%
% See also: Studiable3D, Surface, Series
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 06/04/2025

arguments
    S Studiable3D
    scales double {mustBeNonnegative, mustBeGreaterThan(scales, 0)}
    options.stringScalingFactor double ...
        {mustBeNonnegative, ...
        mustBeGreaterThan(options.stringScalingFactor, 0)} = 1
    options.collectOutput logical = 0

end

% Validate scales and remove scales outside of the scale range of the
% Studiable3D instance
scales = S.validateScale(scales);

% Determine lowest lateral resolutions
lowestResolution = min([S.dx, S.dy]);

% Convert resolution in kernel sizes 
kernelSizes = round(scales ./ lowestResolution ./ 2);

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
    % a Studiable3D instance
    SLP = Series();
    if nargout > 1 || options.collectOutput
        % Same if second output argument is asked or collectOuput options
        % is true
        SHP = Series();

    end

end

% Loop through scales
for ii = 1:nScales
    % Get kernel size
    kernelSize = kernelSizes(ii);

    % Compute standard deviation for the kernel
    sigma = (kernelSize - 1) / 6;

    % Create temporary Surface instances
    SLPtemp = S;
    SHPtemp = S;

    % Apply gaussian filter and get low-pass filtered data
    SLPtemp.Z = imgaussfilt(S.Z, sigma, 'FilterSize', kernelSize);

    % Add prefix and suffix to Studiable3D instance File property
    % A scaling factor is applied to the scale to allowed scales smaller
    % than unit, e.g., nm scale with µm units
    scaleString = round(scales(ii) .* options.stringScalingFactor);
    scaleString = string(pad(num2str(scaleString), 9, 'left', '0'));
    SLPtemp.File = "gaussian_" + SLPtemp.File + "_LP_" + scaleString;
    
    if nScales > 1
        % If multiple scales, add current Studiable3D instance to the
        % output Series
        SLP = SLP.push(SLPtemp);

    else
        % Otherwise, output is a Studiable3D instance
        SLP = SLPtemp;

    end
    
    if nargout > 1 || options.collectOutput
        % Compute high-pass filtered data is second output is asked or
        % collectOuput options is true
        SHPtemp = SHPtemp - SLPtemp;

        % Add prefix and suffix to Surface instance File property
        SHPtemp.File = "gaussian_" + SHPtemp.File + "_HP_" + scaleString;

        if nScales > 1
            % If multiple scales, add current Surface instance to the
            % output Series
            SHP = SHP.push(SHPtemp);
            
        else
            % Otherwise, output is a Studiable3D instance
            SHP = SHPtemp;

        end

    end

end

% If collectOutput is true, gather output into a Series
if options.collectOutput

    % Add SLP to a new Series instance
    SLP = Series().push(SLP);

    % Add SHP to the new SLP Series
    SLP = SLP.push(SHP);

    % Make second output argument empty
    SHP = [];

end

