function studiableSizes = getStudiableSize(SE)
% getStudiableSize - Get the sizes of Studiable instances in a Series
% instance
%
% Syntax
%
%     studiableSizes = SE.getStudiableSize()
%
% Description
%
%     getStudiableSize get the sizes of all Studiable instances from a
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
%     studiableSizes  cell   Cell containing the sizes of all Studiable
%                            instances in the Series instance
%
% Example 1
%
%     % Get sizes of all Studiable instances from a Series instance
%     S = Surface(512);
%     S.Z = rand(512);
%     SE = Series(S);
%     studiableSizes = SE.getStudiableSize();
%
% See also: Series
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

% Get the sizes of all the Studiable instances in the Series instance
studiableSizes = cellfun(@(S) size(S.Z), SE.walk(), UniformOutput = false);
