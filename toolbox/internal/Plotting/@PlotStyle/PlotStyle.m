classdef (Abstract) PlotStyle
% PlotStyle - Abstract class for inheritance of plot style classes
%
% Syntax
%
%     None
%
% Description
%
%     PlotStyle is an abstract class providing methods to the plot style
%     classes.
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
%     None
%
% See also: DefaultStyle, Studiable3D/plot
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/05/2025

    properties
        FontName string
        FontSize double
        LineWidth double
        FigureColor

    end

    methods
        %% Style application
        apply(PS)

    end

end