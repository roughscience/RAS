classdef SurfaceIO
% SurfaceIO - Create SurfaceIO instance
%
% Syntax
%
%     SIO = SurfaceIO
%
% Description
%
%     SurfaceIO creates an interface that can read and write topography
%     files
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
%     SIO      SurfaceIO instance (SurfaceIO)
%
% Example 1
%
%     % Create a SurfaceIO instance
%     SIO = SurfaceIO
%
% See also: Surface
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 29/03/2025

    methods
        %% Constructor
        function SIO = SurfaceIO

        end

        %% Main functions
        [S, h] = read(SIO, filename)
        S = write(SIO, S, filename)

        %% Specific reading functions
        [S, h] = read_sur(SIO, filename)
        [S, h] = read_zygodat(SIO, filename)
        [S, h] = read_al3d(SIO, filename)
        [S, h] = read_opd(SIO, filename, options)

        %% Specific writing functions
        S = write_sur(SIO, S, filename)
    end
end