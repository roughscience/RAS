function OC = addOutput(OC, output)
% addFiles - Add files to a FileSystem files properties
%
% Syntax
%
%     FS = addFiles(FS, request)
%
% Description
%
%     addFiles lists files corresponding to request and adds list to a
%     FileSytem instance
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
%     FS   FileSystem instance (File System)
%
% Example 1
%
%     % Add detected file names to a FileSystem instance
%     FS = FileSystem;
%     FS = FS.addFiles("*.sur");
%
% See also: Batch, removeFiles, reset
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 07/12/2025

arguments
    OC OutputCollection
    output %Output
end

% Add Output instance to an existing OutputCollection instance
OC.list = [OC.list; output];
