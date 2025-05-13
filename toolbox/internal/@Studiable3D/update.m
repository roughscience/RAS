function S = update(S, Z)

arguments
    S Studiable3D
    Z double
end

[S.Ny, S.Nx] = size(Z);
S.Z = Z;