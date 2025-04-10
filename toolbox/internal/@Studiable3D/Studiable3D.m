classdef (Abstract) Studiable3D < Studiable

    properties
        File
        Nx
        x0
        dx
        Xunit
        Ny
        y0
        dy
        Yunit
        dz
        Z
        Zunit
        NMPpercent
    end

    methods
        %% Arithmetic Operators
        S = plus(S, value)
        S = minus(S, value)
        S = times(S, value)
        S = mtimes(S, value)
        S = rdivide(S, value)
        S = mrdivide(S, value)

         %% Surface processing
        S = fill(S)
        S = resample(S, targetSize)
        [S, Sform, formCoeff] = removeform(S, order)
        [SLP, SHP] = gaussianfilter(S, scales)

        %% Conversion
        mat = tomatrix(S)

    end

end