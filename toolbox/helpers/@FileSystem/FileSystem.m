classdef FileSystem
% FileSystem - Create FileSystem instance
%
% Syntax
%
%     FS = FileSystem
%     FS = FileSystem(request)
%     FS = FileSystem(request, fullPath = true)
%
% Description
%
%     FileSystem creates a FileSystem instance to search files.
%
% Input arguments
%
%     None 
%
% Parameter name/value pairs   {default}
% 
%     request   string   Search request looking for compatible filenames
%                        {""}
%     fullPath  logical  If true, the full path of each listed files is
%                        included in the files field of the FileSystem
%                        instance {false}
%  
% Output
%
%     FS        FileSystem
%
% Example 1
%
%     % Create an empty FileSystem instance
%     FS = FileSystem;
%
% Example 2
%
%     % Create a FileSystem instance listing .sur files in the current
%     % directory
%     FS = FileSystem("*.sur");
%
% Example 3
%
%     % Create a FileSystem instance listing .sur files with their full
%     % path in the current directory and its sub-directories
%     FS = FileSystem("**\.sur");
%
% See also: Batch
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 29/04/2025

    properties
        files (:,1) string = string.empty(0,1)

    end

    properties (SetAccess = private)
        fullPath logical

    end

    methods
        function FS = FileSystem(request, options)
            % Initialize a FileSystem instance
            arguments
                request string = "";
                options.fullPath logical = false

            end

            % Set the fullPath properties
            FS.fullPath = options.fullPath;

            % If request is provided, add files to the FileSystem instance
            if ~strcmp(request, "")
                FS = FS.addFiles(request);

            end

        end

        %% File listing methods
        FS = addFiles(FS, request)
        FS = removeFiles(FS, request)
        FS = reset(FS)
        FS = search(FS, request)
        FSArray = splitFiles(FS, n)

    end

end