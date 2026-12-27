function SE = push(SE, newData)
% push - Add new data at the end of a Series instance
%
% Syntax
%
%     SE = SE.push(newData)
%
% Description
%
%     push adds new data at the end of a Series instance. This can be
%     useful to add data after Series initialization.
%
% Input arguments
%
%     SE       Series
%     newData  Studiable instance or Series instance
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
%     % Add a Surface instance to a Series instance
%     S = Surface();
%     SE = Series();
%     SE = SE.push(S);
%
% Example 2
%
%     % Add a Series instance to a Series instance
%     SE = Series();
%     SE2 = Series();
%     SE = SE.push(SE2);
%
% See also: Series, Surface, pop
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 06/04/2025

arguments
    SE Series
    newData
    
end

% Append newData to the Series data property
SE.data{end+1, 1} = newData;