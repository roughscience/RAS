function SE = pop(SE)
% pop - Remove element at the end of a Series instance
%
% Syntax
%
%     SE = pop(SE)
%
% Description
%
%     pop removes element at the end of a Series instance. This can be
%     useful to remove data after Series initialization.
%
% Input arguments
%
%     SE       Series instance
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     SE      Series object (Series)
%
% Example 1
%
%     % Remove a Surface instance to a Series instance
%     S = Surface();
%     SE = Series();
%     SE = SE.push(S);
%     Se = SE.pop();
%
%
%
% See also: Series, Surface, push
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 06/04/2025

% Remove last element from theSeries data property
SE.data(end) = [];