classdef (Abstract) Studiable
% Studiable - Abstract marker class for inheritance of studiable
% classes
%
% Syntax
%
%     None
%
% Description
%
%     Studiable is an abstract class providing a marker to detect
%     compatible Studiable3D and Studiable2D classes and methods to be
%     inherited.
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
% See also: Studiable3D, Studiable2D
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 15/04/2025

    methods
        %% Data modification
        S = rescale(S, a, b)
        S = rename(S, newName)

        %% Logical tests
        result = hasNonMeasuredPoints(S)
        result = hasOnlyNonMeasuredPoints(S)

        %% Instance metadata
        ratio = nonMeasuredPointsPercentage(S)

    end

end