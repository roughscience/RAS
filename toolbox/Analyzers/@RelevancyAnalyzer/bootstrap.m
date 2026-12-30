function RA = bootstrap(RA)
% bootstrap - Run the bootstrap process of a RelevancyAnalyzer instance
%
% Syntax
%
%     RA = RA.bootstrap()
%
% Description
%
%     bootstrap simulates bootstrapped values from the data property of
%     a RelevancyAnalyzer instance.
%
% Input arguments
%
%     RA      RelevancyAnalyzer
%
% Parameter name/value pairs   {default}
%         
%     None
%
% Output
%
%     RA      RelevancyAnalyzer
%
% Example 1
%
%     % Create a RelevancyAnalyzer instance and generate bootstrapped
%     values
%     RA = RelevancyAnalyzer();
%     RA.data = data;
%     RA.bootstrapNumber = 1000;
%     RA.class = "brightness";
%     RA.groupingVariables = ["filter"; "scale"];
%     RA = RA.bootstrap();
%
% Example 2
%
%     % Create a RelevancyAnalyzer instance and generate bootstrapped
%     values
%     RA = RelevancyAnalyzer(data = data, ...
%                            bootstrapNumber = 1000, ...
%                            class = "brightness", ...
%                            groupingVariables = ["filter"; "scale"]);
%     RA = RA.bootstrap();
%
% Example 3
%
%     % Create a RelevancyAnalyzer instance and generate bootstrapped
%     values with standard deviation
%     RA = RelevancyAnalyzer(data = data, ...
%                            bootstrapNumber = 1000, ...
%                            bootstrapEstimator = "std", ...
%                            class = "brightness", ...
%                            groupingVariables = ["filter"; "scale"]);
%     RA = RA.bootstrap();
%
% See also: RelevancyAnalyzer, computeRelevancy, run
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 23/12/2025

arguments
    RA RelevancyAnalyzer

end

if RA.class == ""
    % Raise error if the class property of the
    % RelevancyAnalyzer instance is ""
    error("RAS:RelevancyAnalyzer:EmptyClass", ...
          "The class property in the RelevancyAnalyzer " + ...
          "instance is empty.");

end

if RA.groupingVariables == ""
    % Raise error if the groupingVariables property of the
    % RelevancyAnalyzer instance is ""
    error("RAS:RelevancyAnalyzer:EmptyGroupingVariables", ...
          "The groupingVariables property in the RelevancyAnalyzer " + ...
          "instance is empty.");

end

% Open bootstrap file to export
fid = fopen(RA.bootstrappedFile, "w");

% Check if file is opened
if fid == -1
    % Raise error if file is not opened
    error("RAS:File:FileCannotBeOpened", ...
          "Unable to open file " + RA.bootstrappedFile + ".");

end

% Close file in case of errors
cleanup = onCleanup(@() fclose(fid));

% If verbose is true, start timer
if RA.verbose
    tic;

end

% If verbose is true, give information about the process
if RA.verbose
    progressMessage = "Starting the bootstrap...";
    disp(progressMessage);

end

% Determine grouping variables for the bootstrap process
bootstrapGroups = [RA.class; RA.groupingVariables];

% Find all unique combinations of grouping variables
uniqueGroups = unique(RA.data(:, bootstrapGroups));
uniqueGroupsSize = size(uniqueGroups);

% If verbose is true, give information about the process
if RA.verbose
    progressMessage = "--> Total number of group combinations: " ...
        + uniqueGroupsSize(1) + ".";
    disp(progressMessage);

end

% Determine which variables of the data table property are numeric
variableNames = RA.data.Properties.VariableNames;
numericVariables = varfun(@isnumeric, RA.data, output = "uniform");

% Keep only numeric variables
numericVariables = variableNames(:, numericVariables);

% Determine which variables of the bootstrap grouping variables
% are numeric
isNumericGroupingVariable = ...
    ismember(bootstrapGroups, numericVariables);

% Get number of groups in the bootstrap groups
nGroups = numel(bootstrapGroups);

% Remove lines from the data table if observations are missing 
validLines = true(uniqueGroupsSize(1), 1);
for ii = 1:nGroups
    groupingVariable = bootstrapGroups(ii);
    if isNumericGroupingVariable(ii)
        validLines = validLines ...
            & ~ismissing(uniqueGroups.(groupingVariable));

    end

end
uniqueGroups = uniqueGroups(validLines,:);

% Determine the size of unique groups
uniqueGroupsSize = size(uniqueGroups);

% Preallocate cell to store bootstrap simulations
bootstrapResults = cell(uniqueGroupsSize(1), 1);

% Define a boolean to write file header
writeHeader = true;

for ii = 1:uniqueGroupsSize(1)
    % If verbose is true, give information about the process
    if RA.verbose
        progressMessage = "    --> Working on bootstrap combination: " ...
            + ii + "/" + uniqueGroupsSize(1) + "...";
        disp(progressMessage);

    end

    % Successive filtering depending on unique groups
    for jj = 1:uniqueGroupsSize(2)
        groupingVariable = bootstrapGroups(jj);

        if jj == 1
            if isNumericGroupingVariable(jj)
                subdata = RA.data(RA.data.(groupingVariable) ...
                    == uniqueGroups{ii, jj}, :);
            
            else
                subdata = RA.data(contains(RA.data.(groupingVariable), ...
                    uniqueGroups{ii, jj}), :);

            end

        else
            if isNumericGroupingVariable(jj)
                subdata = subdata(subdata.(groupingVariable) ...
                    == uniqueGroups{ii, jj}, :);

            else
                subdata = subdata(contains(subdata.(groupingVariable), ...
                    uniqueGroups{ii, jj}), :);

            end

        end

    end

    % Preallocate bootstrap table
    bootstrapTable = [];
    
    % Get values from grouping variable for the current unique group
    subdataGroupingVariables = subdata(1, bootstrapGroups);

    % Remove grouping variables
    subdata = removevars(subdata, bootstrapGroups);

    % Keep numeric variable
    subdata = subdata(:, vartype("numeric"));

    % Determine number of picks
    nPicks = height(subdata);

    % Turn table into array
    subdataVariableNames = subdata.Properties.VariableNames;
    subdata = table2array(subdata);

    % Copy bootstrapEstimator properties to avoid large variable
    % broadcasting
    bootstrapEstimator = RA.bootstrapEstimator;

    % Bootstrap loop
    parfor jj = 1:RA.bootstrapNumber
        % Randomly pick indexes with replacement
        pickIdx = randi(nPicks, nPicks, 1);

        % Extract data from picked indexes
        bootPool = subdata(pickIdx, :);

        % Compute the bootstrapped values and concatenate
        % the bootstrapped values
        switch(bootstrapEstimator)
            case "mean"
                bootstrapTable = [bootstrapTable; ...
                    mean(bootPool, "omitnan")];

            case "std"
                bootstrapTable = [bootstrapTable; ...
                    std(bootPool, "omitnan")];

        end

    end

    % Turn back array to table
    bootstrapTable = array2table(bootstrapTable, ...
        VariableNames = subdataVariableNames);

    % Add unique group values to the table
    bootstrapTable = [repmat(subdataGroupingVariables, ...
        RA.bootstrapNumber, 1), ...
        bootstrapTable];

    % Remove the "n" variable if it exists
    if ismember("n", bootstrapTable.Properties.VariableNames)
        bootstrapTable = removevars(bootstrapTable, "n");

    end

    % Add simulation ID to the table
    bootstrapTable.simulation(:) = 1:height(bootstrapTable);
    bootstrapTable = movevars(bootstrapTable, "simulation", "before", 1);

    % Store the current bootstrapped values for the current unique group
    bootstrapResults{ii} = bootstrapTable;

    % Write file header if writeHeader is true
    if writeHeader
        % Get header variables
        header = bootstrapTable.Properties.VariableNames.';

        % Get number of header variables
        variableNumber = numel(header);

        % Define the header format
        formatHeader = ...
            "%s" + string(repmat(';%s', 1, variableNumber - 1)) + "\n";

        % Write header into the file to export
        fprintf(fid, formatHeader, header{:});

        % Define the data format 
        formatData = "";
        for kk = 1:nGroups
            if isNumericGroupingVariable(kk)
                formatData = formatData  + RA.delimiter + "%i";

            else
                formatData = formatData  + RA.delimiter + "%s";

            end

        end

        formatData = string(['%i', ...
        char(formatData), ...
        repmat([char(RA.delimiter), '%f'], 1, ...
        variableNumber - nGroups - 1), '\n']);
        
        % Set the writeHeader to false to avoid this section for other
        % loop iterations
        writeHeader = false;

    end

    % Turn bootstrap value table to cell for file writing
    data = table2cell(bootstrapTable);
    data = data.';

    % Write bootstrapped data into file
    fprintf(fid, formatData, data{:});

end

% Concatenate bootstrapped values into a single table
RA.bootstrapTable = vertcat(bootstrapResults{:});

% Close bootstrap value file to export
fclose(fid);

% If verbose is true, give information about the process
if RA.verbose
    progressMessage = "Bootstrap is complete. Total run time: " ...
        + toc + " seconds.";
    disp(progressMessage);
    
end
