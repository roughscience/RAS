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
%     varargin{1}   FileSystem or string or empty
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
%     % Create an empty Batch instance
%     B = Batch();
%
% Example 2
%
%     % Create a Batch filled with files and run batch
%     fileRequest = "abrasion*.sur";
%     B = Batch(fileRequest);
%     batchFunction = @(x) x.removeForm(3).fill().removeForm(3).write();
%     B.run(batchFunction);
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
            if nargin > 0
                % Check if input is a FileSystem instance
                input = varargin{1};
                if isa(input, "FileSystem")
                    % Get file names from the FileSystem instance
                    FS = varargin{1};
                    B.files = FS.files;
                
                % Check if input is a string or a char
                elseif isstring(input) || ischar(input)
                    % Check number of elements is 1
                    if numel(input) == 1
                        % Search for files
                        FS = FileSystem(input, fullPath = true);

                        % Get file names from the FileSystem instance
                        B.files = FS.files;

                    % Check number of elements is higher than 1
                    elseif numel(input) > 1
                        % Copy file names from input
                        B.files = input;

                    end

                else
                    % Raise error if input is not from suitable type
                    error("Wrong input type.");

                end
            end
        end

        %% Batch processing
        B = run(B, func, varargin)

    end

end