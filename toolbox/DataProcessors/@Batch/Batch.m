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
%     Batch creates a Batch instance for the batch processing of files.
%
% Input arguments
%
%     varargin{1}   FileSystem or string
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     B      Batch
%
% Example 1
%
%     % Create an empty Batch
%     B = Batch();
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
        files (:,1) string

    end

    methods
        function B = Batch(varargin)
            if nargin == 1
                % Check if input is a FileSystem instance
                if isa(varargin{1}, "FileSystem")

                    % Get file names from the FileSystem instance
                    FS = varargin{1};
                    B.files = FS.files;
                
                % Check if input is a string or a char
                elseif isstring(varargin{1}) ...
                        || ischar(varargin{1})

                    % Check number of elements is 1
                    if numel(varargin{1}) == 1
                        request = varargin{1};

                        % Search for files
                        FS = FileSystem(request);

                        % Get file names from the FileSystem instance
                        B.files = FS.files;

                    % Check number of elements is higher than 1
                    elseif numel(varargin{1}) > 1
                        % Copy file names from input
                        B.files = varargin{1};

                    end

                else
                    % Raise error in input is not from suitable type
                    error("Wrong input type.");

                end
            end
        end

        %% Batch processing
        B = run(B, func, varargin)

    end

end