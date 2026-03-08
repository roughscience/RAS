classdef (Abstract) ISO25178
% ISO25178 - Static class for computation of the ISO 25178-2 standard
% parameters
%
% Syntax
%
%     None
%
% Description
%
%     ISO25178 offers methods for the computation of roughness parameters
%     according to the ISO 25 178-2 standard.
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
% Date: 08/05/2025

        methods (Static)
            %% Parameters calculation
            parameters = computeHeightParameters(S)
            parameters = computeHybridParameters(S)
            parameters = computeSpatialParameters(S, s)
            parameters = computeFunctionalParameters(AFC, p, q)
            
        end

end