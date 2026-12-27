function nStudiable = getStudiableNumber(SE)
% getStudiableNumber - Get the number of Studiable instances in a Series
% instance
%
% Syntax
%
%     nStudiable = SE.getStudiableNumber()
%
% Description
%
%     getStudiableNumber gets the number of Studiable instances from a
%     Series instance recursively.
%
% Input arguments
%
%     SE          Series
%
% Parameter name/value pairs   {default}
% 
%     None 
%
% Output
%
%     nStudiable  double    Number of Studiable instances in the Series
%                           instance
%
% Example 1
%
%     % Write all Studiable instances from a Series instance
%     S = Surface(512);
%     S.Z = rand(512);
%     SE = Series(S);
%     nStudiable = SE.getStudiableNumber();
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

% Get the number of Studiable instances in the Series instance
nStudiable = numel(SE.walk());
