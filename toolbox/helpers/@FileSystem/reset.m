function FS = reset(FS)
% reset - Reset the files properties from a FileSystem instance
%
% Syntax
%
%     FS = reset(FS)
%
% Description
%
%     reset erases all file names listed in a FileSystem instance
%
% Input arguments
%
%     FS   FileSystem
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     FS   FileSystem (File System instance)
%
% Example 1
%
%     % Remove all file names from a FileSystem instance
%     FS = FileSystem("*.sur");
%     FS = FS.reset();
%
% See also: Batch, addFiles, removeFiles
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 29/04/2025

arguments
    FS FileSystem
end

% Empty files properties of a FileSystem instance
FS.files = [];