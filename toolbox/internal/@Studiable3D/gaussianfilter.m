function [SLP, SHP] = gaussianfilter(S, scales)
% gaussianfilter - Apply gaussian filtering to Studiable3D instance
%
% Syntax
%
%     [SLP, SHP] = gaussianfilter(S, scales)
%
% Description
%
%     gaussianfilter applies a gaussian filter to a Studiable3D instance.
%     Multiple scales, i.e., cut-offs can be used. In that case, a Series
%     instance is returned.
%
% Input arguments
%
%     S      Studiable3D instance (Studiable3D)
%     scales Double
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     SLP    Studiable3D instance (Studiable3D) or Series instance (Series)
%     if multiple scales
%     SHP    Studiable3D instance (Studiable3D) or Series instance (Series)
%     if multiple scales
%
% Example 1
%
%     % Apply gaussian filter at scale 100 µm
%     SLP = S.gaussianfilter(100);
%
% Example 2
%
%     % Apply gaussian filter at scales 100, 200 and 500 µm
%     % SLP are the low-pass filtered data while SHP are high-pass filtered
%     data
%     [SLP, SHP] = S.gaussianfilter([100 200 500]);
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
end

% Validate scales and remove scales outside of the scale range of the
% Studiable3D instance
scales = S.validatescale(scales);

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
    if nargout > 1
        % Same if second output argument is asked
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
    SLPtemp.File = "gaussian_" + SLPtemp.File + "_LP_" ...
        + string(pad(num2str(scales(ii)), 9, 'left', '0'));
    
    if nScales > 1
        % If multiple scales, add current Studiable3D instance to the
        % output Series
        SLP = SLP.push(SLPtemp);
    else
        % Otherwise, output is a Studiable3D instance
        SLP = SLPtemp;

    end
    
    if nargout > 1
        % Compute high-pass filtered data is second output is asked
        SHPtemp = SHPtemp - SLPtemp;

        % Add prefix and suffix to Surface instance File property
        SHPtemp.File = "gaussian_" + SHPtemp.File + "_HP_" ...
            + string(pad(num2str(scales(ii)), 9, 'left', '0'));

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