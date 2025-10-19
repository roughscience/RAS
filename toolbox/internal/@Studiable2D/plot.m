function h = plot(P)
% plot - Plot data from a Studiable2D instance
%
% Syntax
%
%     h = plot(P)
%
% Description
%
%     plot plots data from a Studiable2D instance
%
% Input arguments
%
%     P        Studiable2D instance (Studiable2D)
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     h     Plot handle
%
% Example 1
%
%     % Plot a Surface instance
%     P = Profile("skin.pro");
%     P.plot();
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
end

% Get Axis handle
ha = gca;

% Compute X-axis values
xx = (0:P.Nx - 1) .* P.dx;

% Plot Z field as a line
h = line(xx, P.Z);

% Set line width
h.LineWidth = 1.5;

% Set axes labels
xlabel(P.Xunit);
ylabel(P.Zunit);

% Set X-axis limit
xlim([0 P.dx*(P.Nx - 1)]);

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