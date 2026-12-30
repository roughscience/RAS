function filenames = search(FS, request)
% search - Search files according to request
%
% Syntax
%
%     filenames = FS.search(request)
%
% Description
%
%     search lists files corresponding to request.
%
% Input arguments
%
%     FS        FileSystem
%     request   string
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     filenames string
%
% Example 1
%
%     % Looks for files
%     FS = FileSystem;
%     fileList = FS.search("*.sur");
%
% See also: Batch
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 29/04/2025

arguments
    FS FileSystem
    request string

end

% Identify files according to request
dirResults = dir(request);
filenames = string({dirResults.name}).';

% Detect if results are files or directories
isdir = cell2mat({dirResults.isdir}.');

% If fullPath is true, add full directory path to each file
if FS.fullPath
    directory = string({dirResults.folder}).';
    filenames = fullfile(directory, filenames);

end

% Remove directories form list
filenames = filenames(~isdir);
