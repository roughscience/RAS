function RA = bootstrap(RA)

arguments
    RA RelevancyAnalyzer
end

fid = fopen(RA.bootstrappedFile, "w");

% Check if file to export has been opened
if fid == -1
    error("File to export cannot be opened.");

end

if RA.verbose
    tic;
end

if RA.verbose
    progressMessage = "Starting the bootstrap...";
    disp(progressMessage);
end

bootstrapGroups = [RA.class; RA.groupingVariables];

% Find all unique combinations of grouping variables
uniqueGroups = unique(RA.data(:, bootstrapGroups));
uniqueGroupsSize = size(uniqueGroups);

if RA.verbose
    progressMessage = "--> Total number of group combinations: " ...
        + uniqueGroupsSize(1) + ".";
    disp(progressMessage);
end

variableNames = RA.data.Properties.VariableNames;
numericVariables = varfun(@isnumeric, RA.data, output = "uniform");
numericVariables = variableNames(:, numericVariables);

isNumericGroupingVariable = ...
    ismember(bootstrapGroups, numericVariables);

nGroups = numel(bootstrapGroups);

validLines = true(uniqueGroupsSize(1), 1);
for ii = 1:nGroups
    groupingVariable = bootstrapGroups(ii);
    if isNumericGroupingVariable(ii)
        validLines = validLines ...
            & ~ismissing(uniqueGroups.(groupingVariable));
    end

end
uniqueGroups = uniqueGroups(validLines,:);

uniqueGroupsSize = size(uniqueGroups);

if nargout > 1
    bootstrapResults = cell(uniqueGroupsSize(1), 1);
end

writeHeader = true;

for ii = 1:uniqueGroupsSize(1)

    if RA.verbose
        progressMessage = "    --> Working on bootstrap combination: " ...
            + ii + "/" + uniqueGroupsSize(1) + "...";
        disp(progressMessage);

    end

    for jj = 1:uniqueGroupsSize(2)

        groupingVariable = bootstrapGroups(jj);

        if jj == 1
            if isNumericGroupingVariable(jj)
                subdata = RA.data(RA.data.(groupingVariable) == uniqueGroups{ii, jj}, :);
            
            else
                subdata = RA.data(contains(RA.data.(groupingVariable), uniqueGroups{ii, jj}), :);

            end
        else
            if isNumericGroupingVariable(jj)
                subdata = subdata(subdata.(groupingVariable) == uniqueGroups{ii, jj}, :);

            else
                subdata = subdata(contains(subdata.(groupingVariable), uniqueGroups{ii, jj}), :);

            end

        end

    end

    % Preallocate bootstrap table
    bootstrapTable = [];
    
    subdataGroupingVariables = subdata(1, bootstrapGroups);

    subdata = removevars(subdata, bootstrapGroups);

    % Keep numeric variable
    subdata = subdata(:, vartype("numeric"));

    % Determine number of picks
    nPicks = height(subdata);

    % Turn table into array
    subdataVariableNames = subdata.Properties.VariableNames;
    subdata = table2array(subdata);

    parfor jj = 1:RA.bootstrapNumber
        pickIdx = randi(nPicks, nPicks, 1);
        bootPool = subdata(pickIdx, :);
        bootstrapTable = [bootstrapTable; mean(bootPool, "omitnan")];

    end

    bootstrapTable = array2table(bootstrapTable, VariableNames = subdataVariableNames);

    bootstrapTable = [repmat(subdataGroupingVariables, ...
        RA.bootstrapNumber, 1), ...
        bootstrapTable];

    if ismember("n", bootstrapTable.Properties.VariableNames)
        bootstrapTable = removevars(bootstrapTable, "n");

    end

    bootstrapTable.simulation(:) = 1:height(bootstrapTable);
    bootstrapTable = movevars(bootstrapTable, "simulation", "before", 1);

    bootstrapResults{ii} = bootstrapTable;

    if writeHeader
        header = bootstrapTable.Properties.VariableNames.';
        variableNumber = numel(header);
        formatHeader = ...
            "%s" + string(repmat(';%s', 1, variableNumber - 1)) + "\n";
        fprintf(fid, formatHeader, header{:});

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
        repmat([char(RA.delimiter), '%f'], 1, variableNumber - nGroups - 1), ...
        '\n']);
        
        writeHeader = false;
    end

    data = table2cell(bootstrapTable);
    data = data.';

    fprintf(fid, formatData, data{:});

end

RA.bootstrapTable = vertcat(bootstrapResults{:});

fclose(fid);

if RA.verbose
    progressMessage = "Bootstrap is complete. Total run time: " + toc + " seconds.";
    disp(progressMessage);
end

end