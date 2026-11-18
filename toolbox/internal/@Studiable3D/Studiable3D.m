classdef (Abstract) Studiable3D < Studiable
% Studiable3D - Abstract class for inheritance of 3D-based studiable
% classes
%
% Syntax
%
%     None
%
% Description
%
%     Studiable3D is an abstract class made to be inherited by 3D-based
%     studiable classes such as the Surface class.
%
% Input arguments
%
%     None
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     None
%
% See also: Surface
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 15/04/2025

    properties
        File (1,1) string
        Nx (1,1) double
        x0 (1,1) double
        dx (1,1) double
        xUnit (1,1) string
        Ny (1,1) double
        y0 (1,1) double
        dy (1,1) double
        yUnit (1,1) string
        dz (1,1) double
        Z (:,:) double
        zUnit (1,1) string
        
    end

    properties (Dependent)
        NMPointsRatio (1,1) double

    end

    methods
        %% Arithmetic Operators
        S = plus(S, value)
        S = minus(S, value)
        S = times(S, value)
        S = mtimes(S, value)
        S = rdivide(S, value)
        S = mrdivide(S, value)
        S = uminus(S)

        %% Surface processing
        S = fill(S)
        S = resample(S, targetSize)
        [S, Sform, formCoeff] = removeForm(S, order)
        [SLP, SHP] = filterGaussian(S, scales, options)
        Soutput = patchwork(S, scales, options)
        S = autocorrelate(S, options)

        %% Data update
        S = update(S, Z)
        S = randomPick(S, npick, length, options)

        %% Plotting
        h = plot(S, options)
        
        %% Conversion
        mat = toTensor(S)

        %% Data validation
        scales = scaleRange(S, options)
        scales = validateScale(S, scales)

        %% Dependent properties
        function ratio = get.NMPointsRatio(S)
            % Compute non-measured points ratio on query
            ratio = S.nonMeasuredPointsRatio();

        end

    end

end