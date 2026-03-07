function idx = argClosest(data, value)
% argClosest - Find closest value inside an array
%
% Syntax
%
%     idx = Math.argClosest(data, value)
%
% Description
%
%     argClosest finds the closest value inside an array based on minimum
%     of differences.
%
% Input arguments
%
%     data     numeric
%     value    numeric
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     idx      double (integer)
%
% Example 1
%
%     % Find value
%     idx = Math.argClosest([1 5 9 15], 8.5);
%
% See also: Math
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 10/05/2025

arguments
    data {mustBeNumeric}
    value (1,1) {mustBeNumeric}

end

% Find index of the closest value in the data array
[~, idx] = min(abs(data - value));

end