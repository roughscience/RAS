function FS = addFiles(FS, request)
% addFiles - Add files to a FileSystem files properties
%
% Syntax
%
%     FS = FS.addFiles(request)
%
% Description
%
%     addFiles lists files corresponding to request and adds list to a
%     FileSystem instance.
%
% Input arguments
%
%     FS        FileSystem
%     request   String
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     FS        FileSystem
%
% Example 1
%
%     % Add detected file names to a FileSystem instance
%     FS = FileSystem;
%     FS = FS.addFiles("*.sur");
%
% See also: Batch, removeFiles, splitFiles, reset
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

% Add files corresponding to request to an existing FileSystem instance
FS.files = [FS.files; FS.search(request)];

% Remove duplicate file names
FS.files = unique(FS.files);