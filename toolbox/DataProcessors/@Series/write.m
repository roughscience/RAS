function SE = write(SE, varargin)



% % Loop through data stored in the Series instance
% for ii = 1:numel(SE.data)
%     % Check if data are a Surface instance
% %     if isa(SE.data{ii}, "Studiable")
%         SE.data{ii} = SE.data{ii}.write(varargin);
% end
% end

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
                currentObj.data{jj} = currentObj.data{jj}.write(varargin{:});

            % Check if data are a Series instance
            elseif isa(currentObj.data{jj}, "Series")
                % Propagate function to the Series instance
                currentObj.data{jj} = currentObj.data{jj}.write(varargin{:});
            end
        end

        % Gather results
        SE.data{ii} = currentObj;

    end
end

% % Loop through data stored in the Series instance
% for ii = 1:numel(SE.data)
%     % Check if data are a Surface instance
%     if isa(SE.data{ii}, "Studiable")
%         % Apply function to the Surface instance
%         SE.data{ii} = func(SE.data{ii}, varargin{:});
% 
%     % Recursive loop through data stored inside the Series instance
%     elseif isa(SE.data{ii}, "Series")
%         % Extract data in the Series instance
%         currentObj = SE.data{ii};
%         for jj = 1:numel(currentObj.data)
%             % Check if data are a Surface instance
%             if isa(currentObj.data{jj}, "Studiable")
%                 % Apply function to the Surface instance
%                 currentObj.data{jj} = func(currentObj.data{jj}, ...
%                     varargin{:});
% 
%             % Check if data are a Series instance
%             elseif isa(currentObj.data{jj}, "Series")
%                 % Propagate function to the Series instance
%                 currentObj.data{jj} = currentObj.data{jj}.run(func, ...
%                     varargin);
%             end
%         end
% 
%         % Gather results
%         SE.data{ii} = currentObj;
% 
%     end
% end

% % Loop through data stored in the Series instance
% for ii = 1:numel(SE.data)
%     % Check if data are a Surface instance
%     if isa(SE.data{ii}, "Studiable")
%         % Apply function to the Surface instance
%         SE.data{ii} = func(SE.data{ii}, varargin{:});
% 
%     % Recursive loop through data stored inside the Series instance
%     elseif isa(SE.data{ii}, "Series")
%         % Extract data in the Series instance
%         currentObj = SE.data{ii};
%         for jj = 1:numel(currentObj.data)
%             % Check if data are a Surface instance
%             if isa(currentObj.data{jj}, "Studiable")
%                 % Apply function to the Surface instance
%                 currentObj.data{jj} = func(currentObj.data{jj}, ...
%                     varargin{:});
% 
%             % Check if data are a Series instance
%             elseif isa(currentObj.data{jj}, "Series")
%                 % Propagate function to the Series instance
%                 currentObj.data{jj} = currentObj.data{jj}.run(func, ...
%                     varargin);
%             end
%         end
% 
%         % Gather results
%         SE.data{ii} = currentObj;
% 
%     end
% end