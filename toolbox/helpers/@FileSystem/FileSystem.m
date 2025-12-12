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
%     FileSystem creates a FileSystem instance to search files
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
%     FS      FileSystem instance (FileSystem)
%
% Example 1
%
%     % Create an empty FileSystem instance
%     FS = FileSystem;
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
        files (:,1) string
    end

    properties (SetAccess = private)
        fullPath logical
    end

    methods
        function FS = FileSystem(request, options)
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