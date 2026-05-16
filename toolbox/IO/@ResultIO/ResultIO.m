classdef (Abstract) ResultIO
% ResultIO - Provide methods for tabular data file reading and
% writing
%
% Syntax
%
%     None
%
% Description
%
%     ResultIO provides methods that can read and write result tabular
%     files.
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
% Date: 18/12/2025

    methods (Static)
        %% Import function
        result = import(filename, newVariableNames, options)
        result = merge(fileList, options)

    end
    
end