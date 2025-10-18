classdef (Abstract) SeriesIO
% SeriesIO - Provide methods for series file reading and writing
%
% Syntax
%
%     SIO = SeriesIO
%
% Description
%
%     SeriesIO provides methods that can read and write series files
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
% See also: Series
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/10/2025

    methods (Static)
        %% Main functions
        % [S, h] = read(filename)
        SE = write(SE, filename)

        %% Specific reading functions
        % [SE, h] = read_ssur(filename)

        %% Specific writing functions
        SE = write_ssur(SE, filename)
        
    end
end