function S = halfsphere(SG, radius)

arguments
    SG Studiable3DGenerator
    radius (1,1) double
end

% Configure generative function
f = @(x, y) - real(sqrt(- (x.^2) - (y.^2) + radius.^2));

% Configure domain
domain = [-SG.Ny/2+1, SG.Ny/2, -SG.Nx/2+1, SG.Nx/2];

% Create Studiable3D instance
S = SG.custom(f, domain);

end