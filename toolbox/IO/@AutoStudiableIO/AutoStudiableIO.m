classdef AutoStudiableIO
% AutoStudiableIO - Create AutoStudiableIO instance
%
% Syntax
%
%     ASIO = AutoStudiableIO
%
% Description
%
%     AutoStudiableIO creates an interface that can detect file formats
%     and read studiable files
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
%     ASIO      AutoStudiableIO instance (AutoStudiableIO)
%
% Example 1
%
%     % Create a AutoStudiableIO instance
%     ASIO = AutoStudiableIO();
%
% See also: Surface, Profile
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 29/04/2025

    methods
        %% Constructor
        function ASIO = AutoStudiableIO

        end

        %% Main functions
        [S, h] = read(ASIO, filename)

    end
end