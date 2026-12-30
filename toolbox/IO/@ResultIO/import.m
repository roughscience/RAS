function result = import(filename, newVariableNames, options)
% import - Read data and split a variable
%
% Syntax
%
%     result = ResultIO.import(filename, newVariableNames)
%
% Description
%
%     import reads a tabular data .csv file and split a variable into
%     columns. Operate in batch so that large tabular data file can be
%     processed.
%
% Input arguments
%
%     filename         string
%     newVariableNames string   Names of the new variables in the result
%                               table
%
% Parameter name/value pairs   {default}
% 
%     batchSize         double  Number of files to process per batch
%                               {100000}
%     delimiter         string  Delimiter for tabular data reading
%                               {"auto"}
%     variableDelimiter string  Delimiter for variable decomposition
%                               {"_"}
%     outputFile        string  Name of the exported tabular file
%                               {"result.csv"}
%     verbose           logical Print message to follow the process
%                               {false}    
%  
% Output
%
%     result            table
%
% Example 1
%
%     % Import data from .csv file
%     filename = "out.csv";
%     newVariables = ["calc", "filtre", "scale"];
%     result = ResultIO.import(filename, newVariables);
%
% Example 2
%
%     % Import data from .csv file with delimiter ";"
%     filename = "out.csv";
%     newVariables = ["calc", "filtre", "scale"];
%     result = ResultIO.import(filename, newVariables, delimiter = ";");
%
% Example 3
%
%     % Import data from .csv file with alternative style new variable
%     % names
%     filename = "out.csv";
%     newVariables = "calc_filtre_scale";
%     result = ResultIO.import(filename, newVariables);
%
% See also: ResultIO 
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 18/12/2025

arguments
    filename (1,1) string {mustBeFile}
    newVariableNames (1,:) string
    options.batchSize (1,1) double ...
        {mustBeInteger, mustBeGreaterThanOrEqual(options.batchSize, 1)} ...
        = 100000
    options.delimiter (1,1) string = "auto"
    options.variableDelimiter (1,1) string = "_"
    options.outputFile (1,1) string = "result.csv"
    options.verbose (1,1) logical = false
    
end

if strcmpi(options.delimiter, "auto")
    % Detect tabular file delimiter
    importOptions = detectImportOptions(filename);

else
    % Use delimiter required by user
    importOptions = detectImportOptions(filename, ...
        Delimiter = options.delimiter);

end

% Open file to import
fid = fopen(filename, "r");

% Raise error if import file cannot be opened
if fid == -1
    % Raise error if file is not opened
    error("RAS:File:FileCannotBeOpened", ...
          "Unable to open file " + filename + ".");

end

% Open file to export
fidExport = fopen(options.outputFile, "Wt");

% Raise error if export file cannot be opened
if fidExport == -1
    % Raise error if file is not opened
    error("RAS:File:FileCannotBeOpened", ...
          "Unable to open file " + options.outputFile + ".");

end

% Get number of variable in the file to import
nVariables = numel(importOptions.VariableNames);

% Define header format for file reading
headerFormat = string(['%s', repmat('%s', 1, nVariables - 1)]);

% Define split variable format for file reading
splitVariableFormat = string(['%s', repmat('%*s', 1, nVariables - 1)]);

% Read header from file to import
header = textscan(fid, headerFormat, 1, ...
                  Delimiter = importOptions.Delimiter, ...
                  CollectOutput = true);
header = string(header{1});

% Standardize new variable names
if numel(newVariableNames) == 1
    % Remove trailing character if necessary
    newVariableNames = char(newVariableNames);
    if strcmpi(newVariableNames(end), "_")
        newVariableNames = newVariableNames(1:end-1);

    end
    newVariableNames = string(newVariableNames);

    % If new variable names are defined using a single string,
    % split string into usable variable names
    newVariableNames = strsplit(newVariableNames, ...
        options.variableDelimiter);
end

% Get number of new variables
nVariablesImport = numel(newVariableNames);

% Define header for the file to export
header = [header, newVariableNames];

% Get number of variable of the header for the file to export
nVariablesExport = numel(header);

% Create header string for the file to export
headerString = strjoin(header, importOptions.Delimiter);

% Write the header of the file to export
fprintf(fidExport, "%s\n", headerString);

% Define data format for file reading
dataFormat = repmat('%s', 1, nVariablesExport);

% Initialize batch counter
batchCounter = 0;

while ~feof(fid)
    % First pass: read data and split variable
    filePosition = ftell(fid);
    data = textscan(fid, dataFormat, ...
        options.batchSize, ...
        Delimiter = importOptions.Delimiter ...
                    + options.variableDelimiter, ...
        CollectOutput = true);
    data = data{1};
    data = data(:,1:end-1);

    % Second pass: read the split variable
    fseek(fid, filePosition, "bof");
    splitVariable = textscan(fid, splitVariableFormat, ...
        options.batchSize, ...
        Delimiter = importOptions.Delimiter, ...
        CollectOutput = true);
    splitVariable = splitVariable{1};

    % Concatenate and reorder data
    data = [splitVariable, ...
            data(:,nVariablesImport + 1:end), ...
            data(:,1:nVariablesImport)];

    % Format data for writing in the file to export
    data = data.';

    % Increment batch counter
    batchCounter = batchCounter + 1;

    % Display progress message if verbose input argument is true
    if options.verbose
        progressMessage = "Writing batch number: " + batchCounter + "...";
        disp(progressMessage);

    end

    % Define data format for file writing
    exportFormat = ['%s', ...
        repmat([char(importOptions.Delimiter), '%s'], ...
        1, nVariablesExport - 1), ...
        '\n'];

    % Write data into file to export
    fprintf(fidExport, exportFormat, data{:});

end

% Close file to import
fclose(fid);

% Close file to export
fclose(fidExport);

% Read exported file if an output argument is required
if nargout > 0
    result = readtable(options.outputFile);

end
