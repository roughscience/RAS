classdef (Abstract) Studiable2D < Studiable

    properties
        File string
        Nx double
        x0 double
        dx double
        Xunit string
        dz double
        Z double
        Zunit string
        NMPpercent double
    end

    methods
        %% Arithmetic Operators
        P = plus(P, value)
        P = minus(P, value)
        P = times(P, value)
        P = mtimes(P, value)
        P = rdivide(P, value)
        P = mrdivide(P, value)
        P = uminus(P)

        %% Surface processing
        % S = fill(S)
        % S = resample(S, targetSize)
        % [S, Sform, formCoeff] = removeform(S, order)
        % [SLP, SHP] = gaussianfilter(S, scales)

        %% Conversion
        mat = tomatrix(P)
    end

end