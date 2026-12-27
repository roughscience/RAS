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
%     SE   Series
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     T    N-dimension array   Array containing a stack of all Z-fields
%                              of the Studiable instances contained in the
%                              Series instance
%
% Example 1
%
%     % Get sizes of all Studiable instances from a Series instance
%     S = Surface(512);
%     S.Z = rand(512);
%     SE = Series(S);
%     SE = SE.push(S);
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

% Get the number of Studiable instance in the Series instance
nStudiables = SE.getStudiableNumber();

% Check if a Studiable instance is in the Series instance
if nStudiables < 1
    error("RAS:Series:Empty", ...
          "No Studiable instances in the Series instance.");

end

% Check if all the Studiable instances have the same size
if ~SE.isSameStudiableSize()
    error("RAS:Series:DifferentStudiableSize", ...
          "All the Studiable instances in the Series instance " ...
        + "must share the same size.");

end

% Get all the Studiable instances from the Series
TGather = cellfun(@(S) S.Z, SE.walk(), UniformOutput = false);

% Define tensor size
sizeStudiable = SE.getStudiableSize();
sizeStudiable = sizeStudiable{1};
sizeTensor = [sizeStudiable, nStudiables];

% Initialize tensor
T = NaN(sizeTensor);

% Convert cell to tensor
for ii = 1:nStudiables
    T(:,:,ii) = TGather{ii};
    
end
