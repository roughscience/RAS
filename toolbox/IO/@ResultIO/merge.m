function result = merge(fileList, options)
% merge - Read tabular data files and concatenate data
%
% Syntax
%
%     result = ResultIO.merge(fileList)
%
% Description
%
%     merge reads tabular data files (e.g., .csv files) and concatenate
%     data into a single table.
%
% Input arguments
%
%     filename      string or FileSystem   List of files to read and merge
%
% Parameter name/value pairs   {default}
%
%     addFilename   logical     Add filenames from the tabular data
%                               files to the concatenated table
%                               {true}    
%  
% Output
%
%     result        table
%
% Example 1
%
%     % Merge data from .csv files
%     fileRequest = "out*.csv";
%     result = ResultIO.merge(fileRequest);
%
% Example 2
%
%     % Merge data from .csv files and do not add filenames to table
%     fileRequest = "out*.csv";
%     result = ResultIO.merge(fileRequest, addFilename = false);
%
% See also: ResultIO 
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 16/05/2026

arguments
    fileList
    options.addFilename (1,1) logical = true

end

if isa(fileList, "FileSystem")
    % Get file names from the FileSystem instance
    FS = fileList;
    files = FS.files;

elseif isstring(fileList) || ischar(fileList)
    % Check if the number of elements is 1
    if isscalar(fileList)
        % Search for files
        FS = FileSystem(fileList, fullPath = true);

        % Get file names from the FileSystem instance
        files = FS.files;

        % Check the number of elements is higher than 1
    elseif numel(fileList) > 1
        % Copy file names from input
        files = fileList;

    end

else
    % Raise error if input is not from suitable type
    error("RAS:ResultIO:merge:WrongInputType", ...
           "The fileList input argument must be " ...
         + "a FileSystem instance, a string array or a char array.");

end

% Check if the files variable is empty
if ~exist("files", "var") || isempty(files)
    % Raise error if no files to merge have been detected
    error("RAS:ResultIO:merge:NoFileToMerge", ...
          "No file to merge. Check the fileList input argument.");

end

% Preallocate a cell array
nFiles = numel(files);
dataCell = cell(nFiles, 1);

% Loop through files
for ii = 1:nFiles
    % Get current filename
    filename = files(ii);

    % Read data from file
    data = readtable(filename);

    % If true, add filename to data
    if options.addFilename
        [~, coreFilename] = fileparts(filename);
        data.File(:) = coreFilename;

    end

    % Store data into cell array
    dataCell{ii} = data;

end

% Concatenate table contained in the cell array
result = vertcat(dataCell{:});

% If true, put filenames at the beginning of the table
if options.addFilename
    result = movevars(result, "File", "Before", 1);

end
