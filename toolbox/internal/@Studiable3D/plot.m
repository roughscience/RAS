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
%     % Plot a Studiable3D instance where lowest point is set to 0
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
        S.Z = S.Z - min(S.Z, [], "all");

    case "centered"
        % Set the mean plane to 0
        S.Z = S.Z - mean(S.Z, "all");

    case "depths"
        % Set the highest point to 0
        S.Z = S.Z - max(S.Z, [], "all");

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

end

% Set axes labels
xlabel(S.Xunit);
ylabel(S.Yunit);
title(cb, S.Zunit);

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
cmap = optimizeColorMap(S, 1.25);
colormap(ha, cmap);

% Remove line display on surface and add shading
h.FaceColor = "interp";
h.LineStyle = "None";
view(2);
camlight;
lighting gouraud;

% Allow 3D rotation of the plot
rotate3d on;

end

%% Helpers function
function cmap = optimizeColorMap(S, percentages)
% Create an optimized colormap depending on the Studiable3D instance data

arguments
    S Studiable3D
    percentages (1,1) double 

end

% Remove non-measured points from the Studiable3D instance values
S.Z = S.Z(~isnan(S.Z));

% Get height values at required percentages
hSpec = quantile(S.Z, [percentages/100 1-percentages/100]);

% Determine resolution of the color map cmap
ncmap = 128;

% Find number of elements of the color map inside percentages
dC = (hSpec(2) - hSpec(1)) ./ ncmap;

% Find number of elements of the color map outside percentages
nSup = round(abs(max(S.Z) - hSpec(2)) ./ dC);
nInf = round(abs(hSpec(1) - min(S.Z)) ./ dC);

% Configure the new colormap
cmap = jet(ncmap);

% Create linear vector to create color gradient evolution
mappingInf = repmat(linspace(0, 1, nInf .* 2 + 1).', 1, 3);
mappingSup = repmat(linspace(0, 1, nSup .* 2 + 1).', 1, 3);

% Modify color gradient with exponential color evolution
kAcceleration = 5;
mappingInf = exp(-kAcceleration * mappingInf);
mappingInf = mappingInf(end:-1:1,:);
mappingSup = 1 - exp(-kAcceleration * mappingSup);

% Apply color gradient evolution to the colormap lower boundary
CoInf = mappingInf .* cmap(1,:);
CoInf = CoInf(1:end-1,:);

% Apply color gradient evolution to the colormap upper boundary
CoSup = repmat(1 .* ones(1,3), nSup .* 2 + 1, 1);
CoSup = mappingSup .* CoSup;
CoSup(:,1) = CoSup(:,1) .* cmap(end,1) + cmap(end,1);
CoSup = CoSup(2:end,:);

% Join lower and upper boundary to the original color map
cmap = [CoInf; cmap; CoSup];

end
