function results = fieldParameters(SE, parameters)
% fieldParameters - Compute field parameters of Studiable stored
% in a Series instances
%
% Syntax
%
%     results = SE.fieldParameters()
%
% Description
%
%     fieldParameters computes roughness parameters for all data stored in
%     a Series instance according to ISO 25 178-2 and stores results in a
%     table.
%
% Input arguments
%
%     SE          Series
%     parameters  string    Parameter or group names to be computed.
%                           See the fieldParameters method of the processed
%                           Studiable instances for allowed values
%                           {"All"}
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     results     table
%
% Example 1
%
%     % Compute roughness parameters on all data stored in a Series
%     instance
%     result = SE.fieldParameters();
%
% See also: Series, Surface
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 06/04/2025

arguments
    SE Series
    parameters (:,1) string = "All"

end

% Initialize a table to store results
results = table;

% Loop through data stored in the Series instance
for ii = 1:numel(SE.data)
    % Compute roughness parameters
    temptable = SE.data{ii}.fieldParameters(parameters);

    % Add file name to the table
    if isprop(SE.data{ii}, "File")
        temptable.File(:) = SE.data{ii}.File;

    end

    % Append data to the result table
    results = [results; temptable];
    
end

% Move File variable at the beginning of the result table
results = movevars(results, "File", "before", 1);
