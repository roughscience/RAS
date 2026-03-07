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
%     Studiable3DGenerator is used for inheritance of 3D studible generator
%     instance.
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
        Nx double
        Ny double
        dx double
        dy double
        dz double
        
    end
    
    methods
        %% Custom builder
        S = custom(SG, f, domain)
        
        %% Mathematical simulations
        S = sinus(SG, amplitude, npeak)
        S = ackley(SG)
        S = halfsphere(SG, radius)
        
        
    end
    
end
        