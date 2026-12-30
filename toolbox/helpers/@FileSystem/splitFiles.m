function FSArray = splitFiles(FS, nSplit)
% splitFiles - Split a FileSystem instance into sub-instances
%
% Syntax
%
%     FSArray = FS.splitFiles(nSplit)
%
% Description
%
%     splitFiles creates an array of FileSystem instances split from 
%     the original FileSystem instance.
%
% Input arguments
%
%     FS       FileSystem
%     nSplit   double
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     FSArray   Array of FileSystem instances
%
% Example 1
%
%     % Split a FileSystem instance into an array of 3 FileSystem instance
%     FS = FileSystem;
%     FS = FS.addFiles("*.sur");
%     FSArray = FS.splitFiles(3);
%
% See also: Batch, addFiles, removeFiles, reset
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 08/12/2025

arguments
    FS FileSystem
    nSplit (1,1) double {mustBeInteger}
    
end

% Get number of files in the FileSystem instance
nFiles = numel(FS.files);

% Raise error if the number of splits is higher than number of files
if nSplit > nFiles
    error("RAS:FileSystem:TooManySplits", ...
          "Number of splits too high compared to the number " ...
        + "of files in the FileSytem instance.")

end

% Preallocate cell for sub FileSystem instances
FSArray = cell(nSplit, 1);

% Define index step
idxStep = ceil(nFiles ./ nSplit);

for ii = 1:nSplit
    % Create a sub FileSystem instance
    subFS = FileSystem(fullPath = FS.fullPath);

    % Define indexes for files array indexing
    startIdx = 1 + idxStep .* (ii - 1);
    endIdx = startIdx + idxStep - 1;
    
    if endIdx > nFiles
        % if end index higher than number of files, end index becomes
        % number of files in the original FileSystem instance
        endIdx = nFiles;

    end

    % Files array indexing
    subFS.files = FS.files(startIdx:endIdx);

    % Append sub FileSystem to cell
    if numel(subFS.files) > 0
        FSArray{ii,1} = subFS;
        
    end

end

% Remove empty splits
FSArray = FSArray(~cellfun(@isempty, FSArray));

% Format cell into array of FileSystem instances
FSArray = vertcat(FSArray{:});
