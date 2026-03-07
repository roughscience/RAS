function result = splitVariable(result, variable2split, ...
    newVariableNames, options)
% splitVariable - Split a variable from a table into columns
%
% Syntax
%
%     result = Result.splitVariable(result, variable2split, ...
%                                   newVariableNames);
%
% Description
%
%     splitVariable split value from a variable of the result table into
%     new variables. New variables can be converted to suitable data types.
%
% Input arguments
%
%     result              table
%     variable2split      string
%     newVariableNames    string
%
% Parameter name/value pairs   {default}
% 
%     typeConversion logical    If true, new variables are converted to
%                               suitable data types: string or double
%                               {true}
%     delimiter      string     Delimiter used for variable decomposition
%                               {"_"}
%  
% Output
%
%     result         table
%
% Example 1
%
%     % Split the "File" variable from a table into new variables and
%     % convert data types
%     filename = "out.csv";
%     result = readtable(filename);
%     newVariables = ["Material"; "Grade"; "Measurement"];
%     result = Result.splitVariable(result, "File", newVariables);
%
% Example 2
%
%     % Split the "File" variable from a table into new variables but
%     % without data type conversion
%     filename = "out.csv";
%     result = readtable(filename);
%     newVariables = ["Material"; "Grade"; "Measurement"];
%     result = Result.splitVariable(result, "File", newVariables, ...
%                                   typeConversion = false);
%
% See also: ResultIO 
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 25/02/2026

arguments
    result table
    variable2split (1,1) string
    newVariableNames (:,1) string
    options.typeConversion (1,1) logical = true
    options.delimiter (1,1) string = "_"

end

% Get the value in the column of the result table
resultSplit = result.(variable2split);

% Convert values to cell if necessary
if ~iscell(resultSplit)
    resultSplit = cellstr(resultSplit);
    
end

% Get number of new variables to create
nNewVariables = numel(newVariableNames);

% If each char array does not end with the delimiter, add the delimiter
% character at the end of the char array
% Reason: If the last character is the delimiter, the textscan function
% can detect the seperation between the consecutive elements inside a cell
for ii = 1:numel(resultSplit)
    % Check if the last character is the delimiter character
    if ~endsWith(resultSplit{ii}, options.delimiter)
        %If false, add the delimiter character at the end of the char
        % array
        resultSplit{ii} = [resultSplit{ii}, char(options.delimiter)];

    end

end

% Split values of the target column variable
resultSplit = textscan([resultSplit{:}], "%s", ...
    "delimiter", options.delimiter);
resultSplit = resultSplit{:};
resultSplit = reshape(resultSplit, ...
    [nNewVariables numel(resultSplit)./nNewVariables]).';

% Convert cell of split values into table
resultDecomposed = cell2table(resultSplit, ...
    "variableNames", newVariableNames);

% If type conversion is active, check new variable compatibility to double
% and convert data types
if options.typeConversion

    % Loop through new variables
    for jj = 1:width(resultDecomposed)
        
        % Get the values from the current variable
        currentValue = resultSplit(:,jj);

        % Optimization: check if first value of the variable is not a
        % numeric value
        firstCurrentValue = currentValue{1};
        isNotNumeric = isempty(sscanf(...
            sprintf(" %s", firstCurrentValue), "%f"));
        
        % If first value of the variable is not a numeric value, convert
        % the variable to string without scanning all values from the
        % variable
        if isNotNumeric
            resultDecomposed.(jj) = string(resultDecomposed.(jj));
        
        % Else, check all values from the variable
        else
            % Convert values from the variable to double. If not possible,
            % temp variable is empty
            temp = sscanf(sprintf(" %s", currentValue{:}), "%f");
            
            if isempty(temp)
                % If temp variable is empty, convert the variable to
                % string
                resultDecomposed.(jj) = string(resultDecomposed.(jj));
                
            else
                % Else, copy the converted value to the variable
                resultDecomposed.(jj) = temp;
                
            end

        end
        
    end
    
end

% Concatenate the new result table with split variables to the
% original table
result = [result, resultDecomposed];
        