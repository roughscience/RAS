function SE = writestudiable(SE, varargin)
% writestudiable - Write all Studiable file
%
% Syntax
%
%     SE.writestudiable(varargin)
%
% Description
%
%     writestudiable writes all Studiable instances from a Series instance
%     into their own file.
%
% Input arguments
%
%     SE        Series object (Series)
%     filename string
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     None
%
% Example 1
%
%     % Write all Studiable instances from a Series instance
%     S = Surface(512);
%     S.Z = rand(512);
%     SE = Series(S);
%     SE.writestudiable();
%
% See also: Series
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/10/2025

for ii = 1:numel(SE.data)
    % Check if data are a Surface instance
    if isa(SE.data{ii}, "Studiable")
        % Apply function to the Surface instance
        SE.data{ii} = SE.data{ii}.write(varargin{:});

    % Recursive loop through data stored inside the Series instance
    elseif isa(SE.data{ii}, "Series")
        % Extract data in the Series instance
        currentObj = SE.data{ii};
        for jj = 1:numel(currentObj.data)
            % Check if data are a Surface instance
            if isa(currentObj.data{jj}, "Studiable")
                % Apply function to the Surface instance
                currentObj.data{jj} = ...
                    currentObj.data{jj}.write(varargin{:});

            % Check if data are a Series instance
            elseif isa(currentObj.data{jj}, "Series")
                % Propagate function to the Series instance
                currentObj.data{jj} = ...
                    currentObj.data{jj}.write(varargin{:});
            end
        end

        % Gather results
        % SE.data{ii} = currentObj;

    end
end