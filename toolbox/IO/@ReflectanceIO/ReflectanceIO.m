classdef (Abstract) ReflectanceIO < StudiableIO
% Reflectance - Provide methods for surface topography file reading and
% writing
%
% Syntax
%
%     None
%
% Description
%
%     ReflectanceIO provides methods that can read and write reflectance
%     map files.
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
% See also: Reflectance
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 04/12/03/2025

    methods (Static)
        %% Main functions
        [R, h] = read(filename)
        R = write(R, filename)

        %% Specific reading functions
        [R, h] = read_rmf(filename)

        %% Specific writing functions
        R = write_rmf(R, filename)
        
        %% Helper functions
        function extensions = supportedFormats()
            % Get the list of supported file formats
            extensions = StudiableIO.supportedFormatsOf("ReflectanceIO");

        end

    end

end