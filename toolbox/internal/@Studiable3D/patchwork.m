function Soutput = patchwork(S, scales, options)
% patchwork - Apply the Patchwork method on a Studiable3D instance
%
% Syntax
%
%     Soutput = S.patchwork(scales, options)
%
% Description
%
%     patchwork creates a patchwork Studiable3D instance.
%     Multiple scales, i.e., cut-offs can be used. In that case, a Series
%     instance is returned.
%
% Input arguments
%
%     S                   Studiable3D
%     scales              double
%
% Parameter name/value pairs   {default}
%
%     method              string  Interpolation method for the patchwork
%                                 Choose from ["linear", "cubic", 
%                                 "spline"]
%                                 {"linear"}
%     keepDimension       logical If true, the return Studiable3D instance
%                                 will be the same size as the input
%                                 Studiable3D instance
%                                 {true}
%     stringScalingFactor double  Scaling factor for the scale string added
%                                 to the File properties of the Studiable3D
%                                 instance. Useful when working with scales
%                                 smaller that Studiable3D instance lateral
%                                 resolutions (dx, dy)
%                                 {1}
%  
% Output
%
%     Soutput             Studiable3D or Series of Studiable3D if
%                         multiple scales are given
%
% Example 1
%
%     % Compute patchwork at scale 100 µm
%     S = S.patchwork(100);
%
% Example 2
%
%     % Compute patchwork at scale 100 µm, 200 µm and 500 µm
%     Soutput = S.patchwork([100 200 500]);
%
% See also: Studiable3D, Surface, Series
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 13/05/2025

arguments
    S Studiable3D
    scales double {mustBeNonnegative, mustBeGreaterThan(scales, 0)}
    options.method string ...
        {mustBeMember(options.method, ["linear", "cubic", "spline"])} ...
        = "linear"
    options.keepDimension logical = true
    options.stringScalingFactor double ...
        {mustBeNonnegative, ...
        mustBeGreaterThan(options.stringScalingFactor, 0)} = 1

end

% Validate scales and remove scales outside of the scale range of the
% Studiable3D instance
scales = S.validateScale(scales);

% Determine lowest lateral resolutions
lowestResolution = min([S.dx, S.dy]);

% Convert scales in pixels 
scalePixelNumber = round(scales ./ lowestResolution);

% Determine number of scales to apply
nScales = numel(scales);

% Save resolution from base Studiable3D
Nx = S.Nx;
Ny = S.Ny;

% Get meshgrid at input Studiable3D resolution
[Xgrid, Ygrid] = meshgrid(1:S.Nx, 1:S.Ny);

% Initialize first ouput argument
if nScales > 1
    % If multiple scales, output is a Series instance. Otherwise, output is
    % a Studiable3D instance
    Soutput = Series();

end

% Loop through scales
for ii = 1:nScales

    % Get current scale value
    currentScale = scales(ii);

    % Get meshgrid at output scale
    [Xscaled, Yscaled] = meshgrid(1:scalePixelNumber(ii):Nx, ...
                                  1:scalePixelNumber(ii):Ny);
 
    % Interpolate data to create a patchwork
    interpolatedZ = interp2(Xgrid, Ygrid, S.Z, ...
        Xscaled, Yscaled, options.method);

    % If true, output Studiable3D instance should be of the same dimension
    % as the original Studiable instance
    if options.keepDimension
        % Interpolate data to create a patchwork at original Studiable3D
        % dimensions
        interpolatedZ = interp2(Xscaled, Yscaled, interpolatedZ, ...
                                Xgrid, Ygrid, "linear");

    end

    % Update Studiable3D with generated patchwork
    Stemp = S.update(interpolatedZ);

    % Adjust resolution if dimensions are changed
    if ~options.keepDimension
        Stemp.dx = currentScale;
        Stemp.dy = currentScale;

    end

    % Add operation data to file name
    % A scaling factor is applied to the scale to allowed scales smaller
    % than unit, e.g., nm scale with µm units
    scaleString = round(scales(ii) .* options.stringScalingFactor);
    scaleString = string(pad(num2str(scaleString), 9, "left", "0"));
    Stemp.File = "patchwork_" + S.File + "_" + scaleString;

    if nScales > 1
        % If multiple scales, add current Studiable3D instance to the
        % output Series
        Soutput = Soutput.push(Stemp);

    else
        % Otherwise, output is a Studiable3D instance
        Soutput = Stemp;

    end

end