classdef SurfaceGenerator < Studiable3DGenerator
% SurfaceGenerator - Create a SurfaceGenerator instance
%
% Syntax
%
%     SG = SurfaceGenerator(dimension, resolution)
%
% Description
%
%     SurfaceGenerator creates a SurfaceGenerator instance for the
%     simulation of Surface instances
%
% Input arguments
%
%     dimension   Double
%     resolution  Double
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     B      SurfaceGenerator instance (SurfaceGenerator)
%
% Example 1
%
%     % Create a SurfaceGenerator instance with default dimension and
%     % resolution
%     SG = SurfaceGenerator;
%
% Example 2
%
%     % Create a SurfaceGenerator instance
%     SG = SurfaceGenerator([640 480], [0.1 0.1 0.001]);
%
% See also: Studiable3DGenerator, Surface
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 05/05/2025
    
    methods
        function SG = SurfaceGenerator(dimension, resolution)
            
            arguments
                dimension (:,1) = [512 512]
                resolution (:,1) = [1 1 1E-8]
            end

            % Parse dimension input argument
            nDimensions = numel(dimension);
            switch nDimensions
                case 1
                    SG.Nx = dimension;
                    SG.Ny = dimension;
                    
                case 2
                    SG.Nx = dimension(2);
                    SG.Ny = dimension(1);

                otherwise
                    error("Number of elements in dimension input " ...
                        + "argument must be 1 or 2.")
                    
            end
            
            % Parse resolution input argument
            nResolutions = numel(resolution);
            switch nResolutions
                case 1
                    SG.dx = resolution;
                    SG.dy = resolution;
                    SG.dz = 1E-8;

                case 2
                    SG.dx = resolution(2);
                    SG.dy = resolution(1);
                    SG.dz = 1E-8;
                    
                case 3
                    SG.dx = resolution(2);
                    SG.dy = resolution(1);
                    SG.dz = resolution(3);

                otherwise
                    error("Number of elements in resolution input " ...
                        + "argument must be 1, 2 or 3.")
                    
            end
            
        end
        
        %% Surface placeholder
        S = template(SG)
        
    end
    
end
        