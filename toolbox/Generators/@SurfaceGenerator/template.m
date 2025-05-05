function S = template(SG)

arguments
    SG SurfaceGenerator
end

% Create empty Surface instance
S = Surface([SG.Ny SG.Nx]);

% Fill resolutions in Surface instance
S.dx = SG.dx;
S.dy = SG.dy;
S.dz = SG.dz;

end