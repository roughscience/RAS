function RA = rankRelevancy(RA, options)
% rankRelevancy - Determine parameter relevancy of a RelevancyAnalyzer
% instance and rank according to relevancy indicator
%
% Syntax
%
%     RA = RA.rankRelevancy()
%
% Description
%
%     rankRelevancy computes the parameter relevancy from the variables
%     in the bootstrapped table property of a RelevancyAnalyzer instance
%     and ranks relevancy.
%
% Input arguments
%
%     RA      RelevancyAnalyzer
%
% Parameter name/value pairs   {default}
%         
%     writeOutputFile logical If true, the ranking of parameter according
%                             to their relevancy is exported into a file
%                             {true}
%
% Output
%
%     RA      RelevancyAnalyzer
%
% Example 1
%
%     % Create a RelevancyAnalyzer instance and find relevant parameters
%     RA = RelevancyAnalyzer();
%     RA.data = data;
%     RA.bootstrapNumber = 1000;
%     RA.class = "brightness";
%     RA.groupingVariables = ["filter"; "scale"];
%     RA = RA.rankRelevancy();
%     relevancy = RA.relevancyTable;
%
% Example 2
%
%     % Create a RelevancyAnalyzer instance and find relevant parameters
%     RA = RelevancyAnalyzer(data = data, ...
%                            bootstrapNumber = 1000, ...
%                            class = "brightness", ...
%                            groupingVariables = ["filter"; "scale"]);
%     RA = RA.rankRelevancy();
%     relevancy = RA.relevancyTable;
%
% See also: RelevancyAnalyzer, bootstrap, run
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 23/12/2025

arguments
    RA RelevancyAnalyzer
    options.writeOutputFile (1,1) logical = true

end

if RA.class == ""
    % Raise error if the class property of the
    % RelevancyAnalyzer instance is ""
    error("RAS:RelevancyAnalyzer:emptyClass", ...
      "The class property in the RelevancyAnalyzer " + ...
      "instance is empty.");

end

if RA.groupingVariables == ""
    % Raise error if the groupingVariables property of the
    % RelevancyAnalyzer instance is ""
    error("RAS:RelevancyAnalyzer:emptyGroupingVariables", ...
      "The groupingVariables property in the RelevancyAnalyzer " + ...
      "instance is empty.");

end

% If verbose is true, give information about the process
if RA.verbose
    progressMessage = "Starting parameter relevancy ranking...";
    disp(progressMessage);

end

% Find all unique combinations of grouping variables
uniqueGroups = unique(RA.bootstrapTable(:, RA.groupingVariables));
uniqueGroupsSize = size(uniqueGroups);

% Get number of groups
nGroups = numel(RA.groupingVariables);

% If verbose is true, give information about the process
if RA.verbose
    progressMessage = "--> Total number of group combinations: " ...
        + uniqueGroupsSize(1) + ".";
    disp(progressMessage);

end

% Determine which variables of the data table property are numeric
variableNames = RA.bootstrapTable.Properties.VariableNames;
numericVariables = varfun(@isnumeric, RA.bootstrapTable, ...
    output = "uniform");

% Keep only numeric variables
numericVariables = variableNames(:, numericVariables);

% Determine which variables of the grouping variables are numeric
isNumericGroupingVariable = ...
    ismember(RA.groupingVariables, numericVariables);

% Preallocate relevancy table
relevancyTable = table;

% Configure main table size
mainTableLines = numel(numericVariables);
mainTableColumns = 6 + numel(RA.groupingVariables);
mainTableSize = [mainTableLines mainTableColumns];

% Configure main table variables
mainTableVariableTypes = [];
for ii = 1:nGroups
    if isNumericGroupingVariable(ii)
        mainTableVariableTypes = [mainTableVariableTypes; "double"];

    else
        mainTableVariableTypes = [mainTableVariableTypes; "string"];

    end
    
end

mainTableVariableTypes = [mainTableVariableTypes; ...
    ["string"; "string"; "double"; "double"; "double"; "uint64"]];
mainTableVariableNames = [RA.groupingVariables; ...
    ["class"; "parameter"; "f"; "p"; "relevancyIndex"; "rank"]];

for ii = 1:uniqueGroupsSize(1)
    % If verbose is true, give information about the process
    if RA.verbose
        progressMessage = "    --> Working on group: " ...
            + ii + "/" + uniqueGroupsSize(1) + "...";
        disp(progressMessage);

    end

    % Succesive filtering depending on unique groups
    for jj = 1:uniqueGroupsSize(2)

        groupingVariable = RA.groupingVariables(jj);

        if jj == 1
            if isNumericGroupingVariable(jj)
                subdata = RA.bootstrapTable(...
                    RA.bootstrapTable.(groupingVariable) ...
                    == uniqueGroups{ii, jj}, :);
            
            else
                subdata = RA.bootstrapTable(...
                    contains(RA.bootstrapTable.(groupingVariable), ...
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

    % Preallocate relevancy table
    mainTable = table(size = mainTableSize, ...
        variableTypes = mainTableVariableTypes, ...
        variableNames = mainTableVariableNames);

    % Get number of observations in the filtered data
    nClassObservations = numel(unique(subdata.(RA.class)));

    % If number of observations is greater than or equal to 1, perform
    % relevancy test (ANOVA if discrete class data or ANCOVA if continuous
    % class data)
    if nClassObservations >= 2
        for kk = 1:numel(numericVariables)
            variableName = numericVariables{kk};
            if ~strcmp(variableName, RA.class) ...
                    && ~any(isnan(subdata.(variableName)))

                if RA.continuousClass
                    % Perform ANCOVA
                    [p, gof] = anovan(subdata.(variableName), ...
                        subdata.(RA.class), ...
                        display = "off", continuous = 1);

                else
                    %Perform ANOVA
                    [p, gof] = anovan(subdata.(variableName), ...
                        subdata.(RA.class), ...
                        display = "off");

                end

                % Get values of all variables in the unique group
                for groupingVariable = RA.groupingVariables.'
                    mainTable.(groupingVariable)(kk) = ...
                        uniqueGroups.(groupingVariable)(ii);

                end

                % Put results into the current step relevancy table
                mainTable.class(kk) = RA.class;
                mainTable.parameter(kk) = string(variableName);

                if ~isnan(gof{2, 6})
                    mainTable.f(kk) = gof{2, 6};

                end

                mainTable.p(kk) = p;

                % Compute relevancy index based on the 5th and 95th
                % percentiles
                dataPercentiles = prctile(subdata.(variableName), [5 95]);
                mainTable.relevancyIndex(kk) = mainTable.f(kk) ...
                    ./ (dataPercentiles(2) - dataPercentiles(1));

            end

        end

        % Concatenante all relevancy table data and the current step
        % relevancy table 
        relevancyTable = [relevancyTable; mainTable];

    end

end

% Clean relevancy table if relevancy could not be computed
relevancyTable = relevancyTable(~isnan(relevancyTable.f), :);
relevancyTable = relevancyTable(relevancyTable.f >= RA.fBoundary(1), :);
relevancyTable = relevancyTable(relevancyTable.f <= RA.fBoundary(2), :);
relevancyTable = rmmissing(relevancyTable);

% Sort data according to sorting variable
relevancyTable = sortrows(relevancyTable, RA.sortingValue, "descend");

% Add rank to the sorted relevancy table
relevancyTable.rank(:) = 1:height(relevancyTable);

% If writeOutputFile is true, write the relevancy table into a file
if options.writeOutputFile
    writetable(relevancyTable, RA.outputFile, delimiter = RA.delimiter);

end

% Add relevancy data to the RelevancyAnalyzer instance
RA.relevancyTable = relevancyTable;

% If verbose is true, give information about the process
if RA.verbose
    progressMessage = "Parameter relevancy ranking is complete.";
    disp(progressMessage);

end
