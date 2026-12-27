function studiableClasses = getStudiableClass(SE)
% getStudiableClass - Get the classes of Studiable instances in a Series
% instance
%
% Syntax
%
%     studiableClasses = SE.getStudiableClass()
%
% Description
%
%     getStudiableClass get the classes of all Studiable instances from a
%     Series instance recursively.
%
% Input arguments
%
%     SE              Series
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     studiableClass  string
%
% Example 1
%
%     % Get class of all Studiable instances from a Series instance
%     S = Surface(512);
%     S.Z = rand(512);
%     SE = Series(S);
%     studiableClasses = SE.getStudiableClass();
%
% See also: Series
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

% Get the classes of all the Studiable instances in the Series instance
studiableClasses = cellfun(@class, SE.walk(), UniformOutput = false);
studiableClasses = string(studiableClasses);
