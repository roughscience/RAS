classdef (Abstract) SurfaceIO < StudiableIO
% SurfaceIO - Provide methods for surface topography file reading and
% writing
%
% Syntax
%
%     None
%
% Description
%
%     SurfaceIO provides methods that can read and write surface 
%     topography files.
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
% Date: 29/03/2025

    methods (Static)
        %% Main functions
        [S, h] = read(filename)
        S = write(S, filename, options)

        %% Specific reading functions
        [S, h] = read_al3d(filename)
        [S, h] = read_dat(filename)
        [S, h, In] = read_nms(filename)
        [S, h] = read_opd(filename, options)
        [S, h, I] = read_os3d(filename)
        [S, h, I] = read_plu(filename)
        [S, h, I] = read_plux(filename)
        [S, h] = read_sdf(filename)
        [S, h] = read_sur(filename)
        [S, h] = read_tmd(filename)
        [S, h, I, ILaser, Laser] = read_vk3(filename)
        [S, h, I, ILaser, Laser] = read_vk4(filename)
        [S, h, I, ILaser, Laser] = read_vk6(filename)
        [S, h, I, ILaser, Laser] = read_vk7(filename)
        [S, h] = read_x3p(filename)
        [S, h] = read_xyz(filename)
        [S, h, I, In] = read_zmg(filename)

        %% Helper reading functions
        [S, h, I, ILaser, Laser] = parse_vk(filename)

        %% Specific writing functions
        S = write_stl(S, filename, fileformat, options)
        S = write_sur(S, filename)
        
        %% Helper functions
        function extensions = supportedFormats()
            % Get the list of supported file formats
            extensions = StudiableIO.supportedFormatsOf("SurfaceIO");

        end

    end

end