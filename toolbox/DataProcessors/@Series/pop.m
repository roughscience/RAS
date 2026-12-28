function SE = pop(SE)
% pop - Remove the element at the end of a Series instance
%
% Syntax
%
%     SE = SE.pop()
%
% Description
%
%     pop removes the element at the end of a Series instance. This can be
%     useful to remove data after Series initialization.
%
% Input arguments
%
%     SE      Series
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     SE      Series
%
% Example 1
%
%     % Remove a Surface instance to a Series instance
%     S = Surface();
%     SE = Series();
%     SE = SE.push(S);
%     Se = SE.pop();
%
% See also: Series, Surface, push
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 06/04/2025

arguments
    SE Series
    
end

% Check if a Studiable instance exists in the Series instance
if isempty(SE.data)
    error("RAS:Series:Empty", ...
          "No Studiable instances in the Series instance.");

end

% Remove the last element from the Series instance data property
SE.data(end) = [];