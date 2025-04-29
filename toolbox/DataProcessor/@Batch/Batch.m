classdef Batch
% Batch - Create Batch instance
%
% Syntax
%
%     B = Batch
%     B = Batch(request)
%
% Description
%
%     Batch creates a Batch instance for the batch processing of files
%
% Input arguments
%
%     varargin{1}   String
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     B      Batch instance (Batch)
%
% Example 1
%
%     % Create an empty Batch
%     B = Batch;
%
% See also: Series
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 29/04/2025

    properties
        files string

    end

    methods
        function B = Batch(varargin)
            if nargin == 1
                B.files = filesystem.search(varargin{1});
            end
        end

    end

end