function SE = writeStudiable(SE)
% writeStudiable - Write all Studiable instance into their own file
%
% Syntax
%
%     SE.writeStudiable()
%
% Description
%
%     writeStudiable writes all Studiable instances from a Series instance
%     into their own file.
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
%     SE.writeStudiable();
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

% Apply the write method to all the Studiable instances in the Series
% instance
SE = SE.map(@(S) S.write());
