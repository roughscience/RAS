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

% Get the number of Studiable instances in the Series instance
nStudiables = SE.getStudiableNumber();

% Check if a Studiable instance is in the Series instance
if nStudiables < 1
    error("RAS:Series:Empty", ...
          "No Studiable instances in the Series instance.");

end

% Check if all the Studiable instances have the same class
if ~SE.isSameStudiableClass()
    error("RAS:Series:DifferentStudiableClass", ...
        "All the Studiable instances in the Series instance " ...
        + "must share the same class.");

end

% Check if all the Studiable instances have the same size
if ~SE.isSameStudiableSize()
    error("RAS:Series:DifferentStudiableSize", ...
          "All the Studiable instances in the Series instance " ...
        + "must share the same size.");

end

% Get all the Studiable instances from the Series
studiables = SE.walk();

% Keep the first Studiable instances as template
S = studiables{1};
