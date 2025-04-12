classdef (Abstract) Studiable3D < Studiable

    properties
        File string
        Nx double
        x0 double
        dx double
        Xunit
        Ny double
        y0 double
        dy double
        Yunit
        dz double
        Z double
        Zunit
        NMPpercent double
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