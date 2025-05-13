function h = plot(P)

arguments
    P Studiable2D
end

% Get Axis handle
ha = gca;

% Compute X-axis values
xx = (0:P.Nx - 1) .* P.dx;

% Plot Z field as a line
h = line(xx, P.Z - mean(P.Z));

% Set line width
h.LineWidth = 1.5;

% Set axes labels
xlabel(P.Xunit);
ylabel(P.Zunit);

% Display axis ticks
ha.TickDir = "out";
ha.XMinorTick = "on";
ha.YMinorTick = "on";

% Display grids on plot
grid on;
grid minor;
ha.GridLineWidth = 1;

% Apply plot style
PS = DefaultStyle;
PS.apply();

% Set plot box aspect ratio
pbaspect([3 1 1]);

% Only draw plot here for performance optimization
drawnow