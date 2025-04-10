classdef (Abstract) Studiable2D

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
        S = plus(S, value)
        S = minus(S, value)
        S = times(S, value)
        S = mtimes(S, value)
        S = rdivide(S, value)
        S = mrdivide(S, value)

        %% Surface processing
        % S = fill(S)
        % S = resample(S, targetSize)
        % [S, Sform, formCoeff] = removeform(S, order)
        % [SLP, SHP] = gaussianfilter(S, scales)

        %% Conversion
        mat = tomatrix(S)
    end

end