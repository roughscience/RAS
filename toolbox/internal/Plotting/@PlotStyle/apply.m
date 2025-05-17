function apply(PS)
% apply - Apply PlotStyle to a plot
%
% Syntax
%
%     apply(PS)
%
% Description
%
%     apply applies a plot style defined in a PlotStyle instance to the
%     current plot
%
% Input arguments
%
%     PS    PlotStyle instance (PlotStyle)
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     None
%
% Example 1
%
%     % Plot a Surface instance
%     S = Surface("Abrasion.sur");
%     S.plot();
%     PS = DefaultStyle();
%     PS.apply();
%
% See also: PlotStyle, DefaultStyle, Studiable3D/plot
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/05/2025

arguments
    PS PlotStyle
end

% Get current figure handle
hfig = gcf;

% Apply style to the figure
hfig.Color = PS.FigureColor;

% Get current axes handle
ha = gca;

% Apply style to the axes
ha.FontName = PS.FontName;
ha.FontSize = PS.FontSize;
ha.LineWidth = PS.LineWidth;