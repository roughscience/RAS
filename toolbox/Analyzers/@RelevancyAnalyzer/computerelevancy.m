function RA = computerelevancy(RA, options)

arguments
    RA RelevancyAnalyzer
    options.writeOutputFile (1,1) logical = true
end

if RA.verbose
    progressMessage = "Starting parameter relevancy ranking...";
    disp(progressMessage);

end

% Find all unique combinations of grouping variables
uniqueGroups = unique(RA.bootstrapTable(:, RA.groupingVariables));
uniqueGroupsSize = size(uniqueGroups);
nGroups = numel(RA.groupingVariables);

if RA.verbose
    progressMessage = "--> Total number of group combinations: " ...
        + uniqueGroupsSize(1) + ".";
    disp(progressMessage);

end

variableNames = RA.bootstrapTable.Properties.VariableNames;
numericVariables = varfun(@isnumeric, RA.bootstrapTable, output = "uniform");
numericVariables = variableNames(:, numericVariables);

isNumericGroupingVariable = ...
    ismember(RA.groupingVariables, numericVariables);

relevancyTable = table;

% Configure main table
mainTableLines = numel(numericVariables);
mainTableColumns = 6 + numel(RA.groupingVariables);
mainTableSize = [mainTableLines mainTableColumns];

mainTableVariableTypes = [];
for ii = 1:nGroups
    if isNumericGroupingVariable(ii)
        mainTableVariableTypes = [mainTableVariableTypes; "double"];

    else
        mainTableVariableTypes = [mainTableVariableTypes; "string"];

    end
end

mainTableVariableTypes = [mainTableVariableTypes; ["string"; "string"; "double"; "double"; "double"; "uint64"]];
mainTableVariableNames = [RA.groupingVariables; ["class"; "parameter"; "f"; "p"; "relevancyIndex"; "rank"]];

for ii = 1:uniqueGroupsSize(1)
    if RA.verbose
        progressMessage = "    --> Working on group: " ...
            + ii + "/" + uniqueGroupsSize(1) + "...";
        disp(progressMessage);

    end

    for jj = 1:uniqueGroupsSize(2)

        groupingVariable = RA.groupingVariables(jj);

        if jj == 1
            if isNumericGroupingVariable(jj)
                subdata = RA.bootstrapTable(RA.bootstrapTable.(groupingVariable) == uniqueGroups{ii, jj}, :);
            
            else
                subdata = RA.bootstrapTable(contains(RA.bootstrapTable.(groupingVariable), uniqueGroups{ii, jj}), :);

            end
        else
            if isNumericGroupingVariable(jj)
                subdata = subdata(subdata.(groupingVariable) == uniqueGroups{ii, jj}, :);

            else
                subdata = subdata(contains(subdata.(groupingVariable), uniqueGroups{ii, jj}), :);

            end

        end

    end

    % Preallocate relevancy table
    mainTable = table(size = mainTableSize, ...
        variableTypes = mainTableVariableTypes, ...
        variableNames = mainTableVariableNames);

    nClassObservations = numel(unique(subdata.(RA.class)));

    if nClassObservations >= 2
        for kk = 1:numel(numericVariables)
            variableName = numericVariables{kk};
            if ~strcmp(variableName, RA.class) ...
                    && ~any(isnan(subdata.(variableName)))

                if RA.continuousClass
                    [p, gof] = anovan(subdata.(variableName), ...
                        subdata.(RA.class), ...
                        display = "off", continuous = 1);
                else
                    [p, gof] = anovan(subdata.(variableName), ...
                        subdata.(RA.class), ...
                        display = "off");
                end

                for groupingVariable = RA.groupingVariables
                    mainTable.(groupingVariable)(kk) = ...
                        uniqueGroups.(groupingVariable)(ii);

                end

                mainTable.class(kk) = RA.class;
                mainTable.parameter(kk) = string(variableName);

                if ~isnan(gof{2, 6})
                    mainTable.f(kk) = gof{2, 6};

                end

                mainTable.p(kk) = p;
                dataPercentiles = prctile(subdata.(variableName), [5 95]);
                mainTable.relevancyIndex(kk) = mainTable.f(kk) ...
                    ./ (dataPercentiles(2) - dataPercentiles(1));

            end

        end

        relevancyTable = [relevancyTable; mainTable];

    end

relevancyTable = relevancyTable(~isnan(relevancyTable.f), :);
relevancyTable = relevancyTable(relevancyTable.f >= RA.fBoundary(1), :); % Removes f values under fmin
relevancyTable = relevancyTable(relevancyTable.f <= RA.fBoundary(2), :); % Removes f values over fmax
relevancyTable = rmmissing(relevancyTable);

relevancyTable = sortrows(relevancyTable, RA.sortingValue, "descend");

relevancyTable.rank(:) = 1:height(relevancyTable);

if options.writeOutputFile
    writetable(relevancyTable, RA.outputFile, delimiter = RA.delimiter);

end

RA.relevancyTable = relevancyTable;

if RA.verbose
    progressMessage = "Parameter relevancy ranking is complete.";
    disp(progressMessage);

end

end