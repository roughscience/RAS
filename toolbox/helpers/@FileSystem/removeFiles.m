function FS = removeFiles(FS, request)
% removeFiles - Remove files from a FileSystem files properties
%
% Syntax
%
%     FS = removeFiles(FS, request)
%
% Description
%
%     removeFiles lists files corresponding to request and removes list
%     from a FileSytem instance
%
% Input arguments
%
%     FS   FileSystem
%     request   String
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     FS   FileSystem instance (FileSystem)
%
% Example 1
%
%     % Remove detected file names from a FileSystem instance
%     FS = FileSystem;
%     FS = FS.removeFiles("*.sur");
%
% See also: Batch, addFiles, splitFiles, reset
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

% Determine file names differences in a FileSystem files properties and a
% search result
FS.files = setdiff(FS.files, FS.search(request));
