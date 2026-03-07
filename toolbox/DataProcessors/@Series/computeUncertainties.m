function S = computeUncertainties(SE)
% computeUncertainties - Compute uncertainty map of all Studiable instances
% in a Series instance
%
% Syntax
%
%     S = SE.computeUncertainties()
%
% Description
%
%     computeUncertainties computes the uncertainties map from data of all
%     Studiable instances from a Series instance and store the
%     uncertainties map into an instance of the same class than all
%     Studiable instances.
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
%     S    Same class than the Studiable sub-class contained in the Series
%          instance
%
% Example 1
%
%     % Get sizes of all Studiable instances from a Series instance
%     S = Surface(512);
%     S.Z = rand(512);
%     S2 = S;
%     S2.Z = rand(512);
%     SE = Series(S);
%     SE = SE.push(S2);
%     uncertaintymap = SE.computeUncertainties();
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

% Get tensor from all Studiable instances in the Series instance
T = SE.toTensor();

% Get the Studiable template in the Series instance
S = getStudiableTemplate(SE);

% Compute standard deviation along last dimension of the tensor
lastDimension = numel(size(T));
S.Z = std(T, [], lastDimension, "omitnan");
