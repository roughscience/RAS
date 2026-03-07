function studiableSizes = getStudiableSize(SE)
% getStudiableSize - Get the sizes of Studiable instances in a Series
% instance
%
% Syntax
%
%     studiableSizes = SE.getStudiableSize()
%
% Description
%
%     getStudiableSize get the sizes of all Studiable instances from a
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
%     studiableSizes  Cell   Cell containing the sizes of all Studiable
%                            instances in the Series instance
%
% Example 1
%
%     % Get sizes of all Studiable instances from a Series instance
%     S = Surface(512);
%     S.Z = rand(512);
%     SE = Series(S);
%     studiableSizes = SE.getStudiableSize();
%
% See also: Series
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 18/10/2025

arguments
    SE Series
    
end

% Initialize cell of Studiable instance sizes contained in the Series
% instance
studiableSizes = cell(0);

for ii = 1:numel(SE.data)
    % Check if data are a Surface instance
    if isa(SE.data{ii}, "Studiable")
        % Apply function to the Surface instance
        studiableSizes =  [studiableSizes; size(SE.data{ii}.Z)];

    % Recursive loop through data stored inside the Series instance
    elseif isa(SE.data{ii}, "Series")
        % Extract data in the Series instance
        currentObj = SE.data{ii};

        for jj = 1:numel(currentObj.data)
            % Check if data are a Surface instance
            if isa(currentObj.data{jj}, "Studiable")
                % Apply function to the Studiable instance
                studiableSizes =  [studiableSizes; ...
                    size(currentObj.data{ii}.Z)];

            % Check if data are a Series instance
            elseif isa(currentObj.data{jj}, "Series")
                % Propagate function to the Series instance
                studiableSizes = [studiableSizes; ...
                    currentObj.data{jj}.getStudiableSize()];

            end

        end

    end

end
