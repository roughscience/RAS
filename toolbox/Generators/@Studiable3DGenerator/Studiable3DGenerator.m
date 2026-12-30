classdef (Abstract) Studiable3DGenerator
% Studiable3DGenerator - Abstract class for generation of Studiable3D
% instance
%
% Syntax
%
%     None
%
% Description
%
%     Studiable3DGenerator is used for inheritance of 3D studiable
%     generator instance.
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
% Example 1
%
%     % Create a SurfaceGenerator instance with default dimension and
%     % resolution
%     SG = SurfaceGenerator();
%
% See also: Studiable3DGenerator, Surface
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 05/05/2025
    
    properties
        Nx (1,1) double
        Ny (1,1) double
        dx (1,1) double
        dy (1,1) double
        dz (1,1) double
        
    end
    
    methods
        %% Custom builder
        S = custom(SG, f, domain)
        
        %% Mathematical simulations
        S = sinus(SG, amplitude, nPeak)
        S = ackley(SG)
        S = halfsphere(SG, radius)
        
    end
    
end
        