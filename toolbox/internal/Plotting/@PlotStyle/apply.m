function apply(PS)

arguments
    PS PlotStyle
end

hfig = gcf;
hfig.Color = PS.FigureColor;

ha = gca;
ha.FontName = PS.FontName;
ha.FontSize = PS.FontSize;
ha.LineWidth = PS.LineWidth;