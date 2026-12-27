function result = isSameStudiableSize(SE)
% isSameStudiableSize - Check if all the Studiable instances in a Series
% have the same size
%
% Syntax
%
%     result = SE.isSameStudiableSize()
%
% Description
%
%     isSameStudiableSize checks if all the Studiable instances in a Series
%     instance have the same size.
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
%     result    logical   True if all Studiable instances in the Series
%                         instance share the same size
%
% Example 1
%
%     % Check if all Studiable instances in a Series instance have the
%     % same size
%     S = Surface(512);
%     S.Z = rand(512);
%     SE = Series(S);
%     result = SE.isSameStudiableSize();
%
% See also: Series, getStudiableSize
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

% Get the sizes of all Studiable instances
studiableSizes = SE.getStudiableSize();

% Check if all Studiable instances have the same size
result = true;
for ii = 1:numel(studiableSizes)
    if ~isequal(studiableSizes{ii}, studiableSizes{1})
        result = false;
        break

    end

end