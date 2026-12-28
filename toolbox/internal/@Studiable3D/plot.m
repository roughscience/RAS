function h = plot(S, options)
% plot - Plot a 3D surface from a Studiable3D instance
%
% Syntax
%
%     h = plot(S)
%
% Description
%
%     plot plots a 3D surface from a Studiable3D instance.
%
% Input arguments
%
%     S                Studiable3D
%
% Parameter name/value pairs   {default}
% 
%     Amplification    double           Z-axis length ratio. Must be a real
%                                       positive value in percentage.
%                                       If value is 0, the Z-axis length
%                                       ratio is automatically computed
%                                       depending on the Z-field data of
%                                       the Studiable3D instance
%                                       {80}
%     Resampling       double           Resample the Studiable3D before
%                                       plotting. Must be a
%                                       integer positive value indicating
%                                       number of points for resampling.
%                                       If value is 0, the Studiable3D
%                                       instance is not resampled before
%                                       plotting.
%                                       {1024}
%     ScaleLimits      double           Two-element vector indication lower
%                                       and upper boundaries for the color
%                                       scale. If value is [0 0], the scale
%                                       limit are automatically computed to
%                                       [min(S.Z) max(S.Z)]
%                                       {[0 0]}
%     ScaleMode        string           Display mode for the color scale.
%                                       Must be either ["absolute", ...
%                                       "heights", "centered", "depths"]
%                                       {"absolute"}
%     OptimizeColors   logical          If true, optimize the colorbar to
%                                       highlight morphological structures
%                                       {true}
%
% Output
%
%     h                Plot handle
%
% Example 1
%
%     % Plot a Studiable3D instance
%     S = Surface("Abrasion.sur");
%     S.plot();
%
% Example 2
%
%     % Plot a Studiable3D instance with amplified Z-axis
%     S = Surface("Abrasion.sur");
%     S.plot(Amplification = 500);
%
% Example 3
%
%     % Plot a Studiable3D instance with user-defined scale limits
%     S = Surface("Abrasion.sur");
%     S.plot(ScaleLimits = [-10 30]);
%
% Example 4
%
%     % Plot a Studiable3D instance where the lowest point is set to 0
%     S = Surface("Abrasion.sur");
%     S.plot(ScaleMode = "heights");
%
% See also: Studiable3D, Surface
%
% References: 
%
%     This file is a modified version of code written by Thierry Tison
%     (2018)
%
% Author: R. Guibert
% Date: 17/05/2025

arguments
    S Studiable3D
    options.Amplification (1,1) double ...
        {mustBeGreaterThanOrEqual(options.Amplification, 0)} = 80
    options.Resampling (1,1) double ...
        {mustBeInteger, ...
        mustBeGreaterThanOrEqual(options.Resampling, 0)} = 1024
    options.ScaleLimits (1,2) double {mustBeNumeric} = [0 0]
    options.ScaleMode (1,1) string ...
        {mustBeMember(options.ScaleMode, ...
                      ["absolute", "heights", "centered", "depths"])} ...
                                   = "absolute"
    options.OptimizeColors (1,1) logical = true

end

% Resample the Studiable3D instance before plotting to increase rendering
% performance
if options.Resampling > 0
    S = S.resample(options.Resampling);

end

% Modify data in the temporary Studiable3D instance to adjust the scale
% display mode for the plot
switch options.ScaleMode
    case "heights"
        % Set the lowest point to 0
        S.Z = S.Z - min(S.Z, [], "all", "omitnan");

    case "centered"
        % Set the mean plane to 0
        S.Z = S.Z - mean(S.Z, "all", "omitnan");

    case "depths"
        % Set the highest point to 0
        S.Z = S.Z - max(S.Z, [], "all", "omitnan");

end

% Get Axis handle
ha = gca;

% Up and down flip data to adapt to Y-axis modified orientation
S.Z = flipud(S.Z);

% Compute X and Y axes values
xx = (0:S.Nx-1) .* S.dx;
yy = (0:S.Ny-1) .* S.dy;

% Plot Z field as a surface
h = surface(ha, xx, yy, S.Z);

% Modify plot limits to fit the plotted data
xlim([xx(1) xx(end)]);
ylim([yy(1) yy(end)]);

% Add a colorbar to plot
cb = colorbar;
cb.LineWidth = 1;

% Modify the colorbar scale limits if options.ScaleLimits input argument
% is used
if ~(all(options.ScaleLimits == [0 0]))
    cb.Limits = options.ScaleLimits;

else
    % Set the height limits for the colorbar
    zLimits = [min(S.Z, [], "all", "omitnan") ...
               max(S.Z, [], "all", "omitnan")];
    cb.Limits = zLimits;

end

% Set axes labels
xlabel(S.xUnit);
ylabel(S.yUnit);
title(cb, S.zUnit);

% Display axis ticks
ha.TickDir = "out";
ha.XMinorTick = "on";
ha.YMinorTick = "on";

if options.Amplification > 0
    % Modify Z-axis length ratio is amplification is higher than 0
    zAmplitudeRatio = 1 ./ (options.Amplification ./ 100);
    daspect(ha, [1 1 zAmplitudeRatio]);

end

% Apply plot style
PS = DefaultStyle;
PS.apply();

% Apply colormap
cmap = Colormap.rainbow();
colormap(ha, cmap);

if options.OptimizeColors
    % Get limits of the core height values of the Studiable3D instance
    heightPercentiles = 1.25;
    coreHeightLimits = quantile(S.Z(:), ...
        [heightPercentiles/100 1 - heightPercentiles/100]);

    % Set the color limits for the colorbar
    clim(ha, coreHeightLimits);
    
end

% Remove line display on surface and add shading
h.FaceColor = "interp";
h.LineStyle = "None";
camlight;
lighting gouraud;

% Set view to top view
view(2);

% Allow 3D rotation of the plot
rotate3d on;
