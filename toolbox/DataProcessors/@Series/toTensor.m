function T = toTensor(SE)
% toTensor - Combine data of all Studiable instances in a Series instance
% into a tensor
%
% Syntax
%
%     T = SE.toTensor()
%
% Description
%
%     toTensor gets all data from the Studiable instances in a Series
%     instance recursively and store them into a tensor.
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
%     T    N-dimension array   New array containing a stack of all Z-fields
%                              of the Studiable instances contained in the
%                              Series instances
%
% Example 1
%
%     % Get sizes of all Studiable instances from a Series instance
%     S = Surface(512);
%     S.Z = rand(512);
%     SE = Series(S);
%     T = SE.toTensor();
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

% Create a cell for temporary storage
Tgather = cell(0);

for ii = 1:numel(SE.data)
    % Check if data are a Surface instance
    if isa(SE.data{ii}, "Studiable")
        % Apply function to the Surface instance
        Tgather =  [Tgather; SE.data{ii}.Z];

    % Recursive loop through data stored inside the Series instance
    elseif isa(SE.data{ii}, "Series")
        % Extract data in the Series instance
        currentObj = SE.data{ii};

        for jj = 1:numel(currentObj.data)
            % Check if data are a Surface instance
            if isa(currentObj.data{jj}, "Studiable")
                % Apply function to the Studiable instance
                Tgather =  [Tgather; ...
                    currentObj.data{ii}.Z];

            % Check if data are a Series instance
            elseif isa(currentObj.data{jj}, "Series")
                % Propagate function to the Series instance
                Tgather = [Tgather; ...
                    currentObj.data{jj}.toTensor()];

            end
        end

    end
end

% Define tensor size
sizeStudiable = SE.getStudiableSize();
sizeStudiable = sizeStudiable{1};
sizeTensor = [sizeStudiable, nStudiables];

% Initialize tensor
T = NaN(sizeTensor);

% Convert cell to tensor
for ii = 1:nStudiables
    T(:,:,ii) = Tgather{ii};
    
end
