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
%     are from the same class
%
% Input arguments
%
%     SE        Series object (Series)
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

% Get classes of all Studiable instances
classes = SE.getStudiableClass();

% Check if all Studiable instances shares the same class
result = all(ismember(classes, classes(1)));