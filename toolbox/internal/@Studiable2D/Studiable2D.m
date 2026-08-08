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
%     Studiable2D is an abstract class made to be inherited by 2D-based
%     studiable classes such as the Profile class.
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
        File (1,1) string
        Nx (1,1) double
        x0 (1,1) double
        dx (1,1) double
        Xunit (1,1) string
        dz (1,1) double
        Z (:,1) double
        Zunit (1,1) string
        NMPpercent (1,1) double
        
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
        [P, Pform, formCoeff] = removeForm(P, order)
        [PLP, PHP] = filterGaussian(P, scales, options)

        %% Data update
        P = update(P, Z)

        %% Plotting
        h = plot(P, options)

        %% Conversion
        mat = toTensor(P)

        %% Data validation
        scales = scaleRange(P, options)
        scales = validateScale(P, scales)

    end

end