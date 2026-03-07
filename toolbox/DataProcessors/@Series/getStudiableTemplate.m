function S = getStudiableTemplate(SE)
% getStudiableTemplate - Get the Studiable template of Studiable instances
% in a Series instance
%
% Syntax
%
%     S = SE.getStudiableTemplate()
%
% Description
%
%     getStudiableTemplate gets a Studiable instance of the same class than
%     all Studiable instances from a Series instance recursively.
%
% Input arguments
%
%     SE        Series
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     S         Studiable of same class as all Studiable sub-classes in the
%               Series instance
%
% Example 1
%
%     % Get sizes of all Studiable instances from a Series instance
%     S = Surface(512);
%     S.Z = rand(512);
%     SE = Series(S);
%     S2 = SE.getStudiableTemplate();
%
% See also: Series
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 19/10/2025

arguments
    SE Series
    
end

% Get number of studiables to write
nStudiables = SE.getStudiableNumber();

% Check a Studiable instance is in the Series instance
if nStudiables < 1
    error("No Studiable instance in the Series instance.");

end

% Check if all studiable instances have the same size
if ~SE.isSameStudiableSize()
    error("All studiables must have the same size " ...
        + "to be written into a file.");

end

for ii = 1:numel(SE.data)
    % Check if data are a Surface instance
    if isa(SE.data{ii}, "Studiable")
        % Apply function to the Surface instance
        S = SE.data{ii};
        break

    % Recursive loop through data stored inside the Series instance
    elseif isa(SE.data{ii}, "Series")
        % Extract data in the Series instance
        currentObj = SE.data{ii};
        for jj = 1:numel(currentObj.data)
            % Check if data are a Surface instance
            if isa(currentObj.data{jj}, "Studiable")
                % Apply function to the Studiable instance
                S = SE.data{ii};
                break

            % Check if data are a Series instance
            elseif isa(currentObj.data{jj}, "Series")
                % Propagate function to the Series instance
                S = currentObj.data{jj}.getStudiableTemplate();

            end
        end

    end
end