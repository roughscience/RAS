function S = uncertainties(SE)
% uncertainties - Compute uncertainty map of all Studiable instances
% in a Series instance
%
% Syntax
%
%     S = SE.uncertainties()
%
% Description
%
%     uncertainties computes the uncertainties map from data of all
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
%     uncertaintyMap = SE.uncertainties();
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

% Get all the Studiable instance in the Series instances
studiables = SE.walk();

% Check if a Studiable instance exists in the Series instance
if numel(studiables) < 1
    error("RAS:Series:Empty", ...
          "No Studiable instances in the Series instance.");

end

% Check if all the Studiable instances have the same class
if ~SE.isSameStudiableClass()
    error("RAS:Series:DifferentStudiableClass", ...
          "All the Studiables instances in the Series instance " ...
        + "must share the same class.");

end

% Check if all the Studiable instances have the same size
if ~SE.isSameStudiableSize()
    error("RAS:Series:DifferentStudiableSize", ...
          "All the Studiable instances in the Series instance " ...
        + "must share the same size.");

end

% Get tensor from all Studiable instances in the Series instance
T = SE.toTensor();

% Get the Studiable template in the Series instance
S = SE.getStudiableTemplate();

% Compute standard deviation along the last dimension of the tensor
lastDimension = numel(size(T));
S.Z = std(T, [], lastDimension, "omitnan");
