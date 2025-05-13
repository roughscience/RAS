function h = plot(S)

arguments
    S Studiable3D
end

figure;
ha = gca;
S.Z = flipud(S.Z);
% h = surf(S.Z);
xx = (0:S.Nx-1) .* S.dx;
yy = (0:S.Ny-1) .* S.dy;
h = surface(ha, xx, yy, S.Z);

h.FaceColor = "interp";
h.LineStyle = "None";
% h.Color = [252 252 220] ./ 255;

xlim([xx(1) xx(end)]);
ylim([yy(1) yy(end)]);

cb = colorbar;
cb.LineWidth = 1;

xlabel(S.Xunit);
ylabel(S.Yunit);

title(cb, S.Zunit);

ha.TickDir = "out";
ha.XMinorTick = "on";
ha.YMinorTick = "on";

PS = DefaultStyle;
PS.apply();

view(2);
camlight;
lighting gouraud;

rotate3d on;
drawnow