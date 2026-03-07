function studiableClasses = getStudiableClass(SE)
% getStudiableClass - Get the classes of Studiable instances in a Series
% instance
%
% Syntax
%
%     studiableClasses = SE.getStudiableClass()
%
% Description
%
%     getStudiableClass get the classes of all Studiable instances from a
%     Series instance recursively.
%
% Input arguments
%
%     SE              Series
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     studiableClass  string
%
% Example 1
%
%     % Get class of all Studiable instances from a Series instance
%     S = Surface(512);
%     S.Z = rand(512);
%     SE = Series(S);
%     studiableClasses = SE.getStudiableClass();
%
% See also: Series
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/10/2025

arguments
    SE Series
    
end

% Initialize array containing the class of each Studiable instance in the
% Series instance
studiableClasses = [];

for ii = 1:numel(SE.data)
    % Check if data are a Surface instance
    if isa(SE.data{ii}, "Studiable")
        % Apply function to the Surface instance
        studiableClasses =  [studiableClasses; class(SE.data{ii})];

    % Recursive loop through data stored inside the Series instance
    elseif isa(SE.data{ii}, "Series")
        % Extract data in the Series instance
        currentObj = SE.data{ii};

        for jj = 1:numel(currentObj.data)
            % Check if data are a Surface instance
            if isa(currentObj.data{jj}, "Studiable")
                % Apply function to the Studiable instance
                studiableClasses =  [studiableClasses; ...
                    class(currentObj.data{ii})];

            % Check if data are a Series instance
            elseif isa(currentObj.data{jj}, "Series")
                % Propagate function to the Series instance
                studiableClasses = [studiableClasses; ...
                    currentObj.data{jj}.getstudiableclass()];

            end

        end

    end
    
end

% Convert to string array
studiableClasses = string(studiableClasses);