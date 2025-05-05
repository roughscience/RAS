function S = custom(SG, f, domain)

arguments
    SG Studiable3DGenerator
    f function_handle
    domain (4,1) = [0 1 0 1];
end

% Create Studiable3D placeholder
S = SG.template();

% Define domain grid
[X, Y] = meshgrid(linspace(domain(1), domain(2), SG.Nx), ...
                  linspace(domain(3), domain(4), SG.Ny));
              
% Apply function f to the grid
S.Z = f(X, Y);