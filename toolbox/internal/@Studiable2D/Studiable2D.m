classdef (Abstract) Studiable2D < Studiable
% Studiable2D - Abstract class for inheritance of 2D-based studiable
% classes
%
% Syntax
%
%     None
%
% Description
%
%     Studiable3D is an abstract class made to be inherited by 2D-based
%     studiable classes such as the Profile class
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
% See also: Profile
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 15/04/2025

    properties
        File string
        Nx double
        x0 double
        dx double
        Xunit string
        dz double
        Z (:,1) double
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

        %% Profile processing
        P = fill(P)
        % P = resample(P, targetSize)
        [P, Pform, formCoeff] = removeform(P, order)
        % [PLP, PHP] = gaussianfilter(P, scales)

        %% Plotting
        h = plot(S)

        %% Conversion
        mat = tomatrix(P)
    end

end