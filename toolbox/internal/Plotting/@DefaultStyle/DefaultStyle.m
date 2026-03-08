classdef DefaultStyle < PlotStyle
% DefaultStyle - Class providing plot style settings
%
% Syntax
%
%     None
%
% Description
%
%     DefaultStyle provides plot style settings for plots.
%
% Input arguments
%
%     None
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     PS    DefaultStyle
%
% Example 1
%
%     % Create a DefaultStyle instance
%     PS = DefaultStyle();
%
% See also: PlotStyle, Studiable3D/plot
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/05/2025

    methods
        function PS = DefaultStyle()
            % Initialize a DefaultStyle instance
            PS.FontName = 'times';
            PS.FontSize = 16;
            PS.LineWidth = 2.0;
            PS.FigureColor = 'w';

        end
        
    end

end