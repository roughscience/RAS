classdef ProfileIO
% ProfileIO - Create ProfileIO instance
%
% Syntax
%
%     PIO = ProfileIO
%
% Description
%
%     ProfileIO creates an interface that can read and write topographic
%     profile files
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
%     PIO      ProfileIO instance (ProfileIO)
%
% Example 1
%
%     % Create a ProfileIO instance
%     PIO = ProfileIO
%
% See also: Profile
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 12/04/2025

    methods
        %% Constructor
        function PIO = ProfileIO

        end

        %% Main functions
        [P, h] = read(PIO, filename)
        write(PIO, P, filename)

        %% Specific reading functions
        [P, h] = read_pro(SIO, filename)

        %% Specific writing functions
        write_pro(PIO, P, filename)

    end
end