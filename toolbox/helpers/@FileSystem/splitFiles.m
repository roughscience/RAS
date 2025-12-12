function FSArray = splitFiles(FS, n)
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
% Date: 08/12/2025

arguments
    FS FileSystem
    n (1,1) double {mustBeInteger}
end

% Remove duplicate file names
FS.files = unique(FS.files);

FSArray = [];

nFiles = numel(FS.files);
idxStep = ceil(nFiles ./ n);

for ii = 1:n
    subFS = FileSystem();
    startIdx = 1 + idxStep(ii - 1);
    endIdx = startIdx + idxStep;

    if endIdx > nFiles
        endIdx = nFiles;

    end

    subFS.files = subFS.files(startIdx:endIdx);

    FSArray = [FSArray; subFS];

end