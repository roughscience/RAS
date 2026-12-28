function result = isSameStudiableClass(SE)
% isSameStudiableClass - Check if all the classes of Studiable instances
% in a Series instance belong to the same class
%
% Syntax
%
%     result = SE.isSameStudiableClass()
%
% Description
%
%     isSameStudiableClass checks if the classes of all Studiable instances
%     are from the same class.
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
%                         instance share the same class
%
% Example 1
%
%     % Write all Studiable instances from a Series instance
%     S = Surface(512);
%     S.Z = rand(512);
%     SE = Series(S);
%     result = SE.isSameStudiableClass();
%
% See also: Series, getStudiableClass
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/10/2025

arguments
    SE Series
    
end

% Get the classes of all Studiable instances
classes = SE.getStudiableClass();

% Check if all Studiable instances share the same class
result = ~isempty(classes) && all(ismember(classes, classes(1)));
