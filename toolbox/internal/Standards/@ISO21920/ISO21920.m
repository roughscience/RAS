classdef (Abstract) ISO21920
% ISO21920 - Static class for computation of the ISO 21920-2 standard
% parameters
%
% Syntax
%
%     None
%
% Description
%
%     ISO21920 offers methods for the computation of roughness parameters
%     according to the ISO 21920-2 standard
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
            parameters = computeHeightParameters(P, options)
            parameters = computeHybridParameters(P)
            % parameters = computeSpatialparameters(P, s)

            %% Helpers
            sections = getSections(P, options)
        end

end