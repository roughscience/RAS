classdef (Abstract) ProfileIO < StudiableIO
% ProfileIO - Provide methods for profile topography file reading and
% writing
%
% Syntax
%
%     None
%
% Description
%
%     ProfileIO provides methods that can read and write profile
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
% See also: Profile
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 12/04/2025

    methods (Static)
        %% Main functions
        [P, h] = read(filename)
        P = write(P, filename)

        %% Specific reading functions
        [P, h] = read_pro(filename)

        %% Specific writing functions
        P = write_pro(P, filename)

        %% Helper functions
        function extensions = supportedFormats()
            % Get the list of supported file formats
            extensions = StudiableIO.supportedFormatsOf("ProfileIO");

        end

    end

end