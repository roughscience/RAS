function OC = reset(OC)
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
%     FS   FileSystem instance (FileSystem)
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
% Date: 06/12/2025

arguments
    OC OutputCollection
end

% Empty list property of a FileSystem instance
OC.list = {};