function h = show(R)
% show - Display image from a Reflectance instance
%
% Syntax
%
%     h = show(R)
%
% Description
%
%     show display a Reflectance instance as an image
%
% Input arguments
%
%     R        Reflectance instance (Reflectance)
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
%     % Display a Reflectance instance
%     S = Surface("Abrasion.sur");
%     R = S.toReflectance();
%     R.show();
%
% See also: show
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 30/11/2025

arguments
    R Reflectance
end

% Get Axis handle
ha = gca;

% Up and down flip data to adapt to Y-axis modified orientation
R.Z = flipud(R.Z);

% Compute X and Y axes values
xx = (0:R.Nx-1) .* R.dx;
yy = (0:R.Ny-1) .* R.dy;

% Plot Z field as a surface
h = imshow(R.Z);

% Define values on X and Y axes
h.XData = xx;
h.YData = yy;

% Modify Y-axis direction
ha.YDir = "normal";

% Modify plot limits to fit the plotted data
xlim([xx(1) xx(end)]);
ylim([yy(1) yy(end)]);

% Add a colorbar to plot
cb = colorbar;
cb.LineWidth = 1;

% Set axes labels
xlabel(R.Xunit);
ylabel(R.Yunit);
title(cb, R.Zunit);

% Display axis
axis on;

% Remove ticks on top and right axes
ha.Box = "off";

% Display axis ticks
ha.TickDir = "out";
ha.XMinorTick = "on";
ha.YMinorTick = "on";

% Apply plot style
PS = DefaultStyle;
PS.apply();

% Draw plot with all previous settings
drawnow

end