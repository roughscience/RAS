function h = plot(P, options)
% plot - Plot data from a Studiable2D instance
%
% Syntax
%
%     h = P.plot()
%
% Description
%
%     plot plots data from a Studiable2D instance.
%
% Input arguments
%
%     P                Studiable2D
%
% Parameter name/value pairs   {default}
% 
%     Amplification    double           Z-axis length ratio. Must be a real
%                                       positive value in percentage.
%                                       If value is 0, the Z-axis length
%                                       ratio is automatically computed
%                                       depending on the Z-field data of
%                                       the Studiable3D instance
%                                       {0}
%     ScaleLimits      double           Two-element vector indication lower
%                                       and upper boundaries for the color
%                                       scale. If value is [0 0], the scale
%                                       limit are automatically computed to
%                                       [min(P.Z) max(P.Z)]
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
%     % Plot a Profile instance
%     P = Profile("skin.pro");
%     P.plot();
%
% Example 2
%
%     % Plot a Studiable2D instance with amplified Y-axis
%     P = Profile("skin.pro");
%     P.plot(Amplification = 500);
%
% Example 3
%
%     % Plot a Studiable2D instance with user-defined scale limits,
%     % i.e., Y-axis limits
%     P = Profile("skin.pro");
%     P.plot(ScaleLimits = [-10 30]);
%
% Example 4
%
%     % Plot a Studiable2D instance where the lowest point is set to 0
%     P = Profile("skin.pro");
%     P.plot(ScaleMode = "heights");
%
% See also: Studiable2D, Profile
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/05/2025

arguments
    P Studiable2D
    options.Amplification (1,1) double ...
        {mustBeGreaterThanOrEqual(options.Amplification, 0)} = 0
    options.ScaleLimits (1,2) double {mustBeNumeric} = [0 0]
    options.ScaleMode (1,1) string ...
        {mustBeMember(options.ScaleMode, ...
        ["absolute", "heights", "centered", "depths"])} ...
        = "absolute"

end

% Modify data in the temporary Studiable2D instance to adjust the scale
% display mode for the plot
switch options.ScaleMode
    case "heights"
        % Set the lowest point to 0
        P.Z = P.Z - min(P.Z, [], "all", "omitnan");

    case "centered"
        % Set the mean plane to 0
        P.Z = P.Z - mean(P.Z, "all", "omitnan");

    case "depths"
        % Set the highest point to 0
        P.Z = P.Z - max(P.Z, [], "all", "omitnan");

end

% Get Axis handle
ha = gca;

% Compute X-axis values
xx = (0:P.Nx - 1) .* P.dx;

% Plot Z field as a line
h = line(xx, P.Z);

% Set line width
h.LineWidth = 1.0;

% Set axes labels
xlabel(P.xUnit);
ylabel(P.zUnit);

% Set X-axis limits
xlim([0 P.dx*(P.Nx - 1)]);

% Modify the Y-axis limits if options.ScaleLimits input argument
% is used
if ~(all(options.ScaleLimits == [0 0]))
    ha.YLim = options.ScaleLimits;

else
    % Set the height limits for the colorbar
    yLimits = [min(P.Z, [], "all", "omitnan") ...
        max(P.Z, [], "all", "omitnan")];
    ha.YLim = yLimits;

end

% Display axis ticks
ha.TickDir = "out";
ha.XMinorTick = "on";
ha.YMinorTick = "on";

% Display grids on plot
grid on;
ha.XMinorGrid = "on";
ha.YMinorGrid = "on";
ha.GridLineWidth = 1;

% Apply plot style
PS = DefaultStyle;
PS.apply();

% Set plot box aspect ratio
pbaspect([3 1 1]);

if options.Amplification > 0
    % Modify Z-axis length ratio is amplification is higher than 0
    % For a Profile instance, the Z-axis is the second axis on the plot
    zAmplitudeRatio = 1 ./ (options.Amplification ./ 100);
    daspect(ha, [1 zAmplitudeRatio 1]);

end
