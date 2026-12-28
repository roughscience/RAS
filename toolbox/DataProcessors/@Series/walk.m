function studiables = walk(SE)
% walk - Get all the Studiable instances from a Series instance
%
% Syntax
%
%     studiables = SE.walk()
%
% Description
%
%     walk gets all the Studiable instances in a Series instance
%     recursively and store them into a cell array.
%
% Input arguments
%
%     SE            Series
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     studiables    cell       Cell array containing all the Studiable
%                              instances contained in the Series instances
%
% Example 1
%
%     % Get all Studiable instances from a Series instance
%     S = Surface(512);
%     S.Z = rand(512);
%     SE = Series(S);
%     SE = SE.push(S);
%     studiables = SE.walk();
%
% See also: Series, map, Surface, Profile
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 27/12/2026

arguments
    SE Series

end

% Initialize a cell array to gather the Studiable instances in the Series
% instance
studiables = {};

for ii = 1:numel(SE.data)
    % Check if data are a Studiable instance
    if isa(SE.data{ii}, "Studiable")
        % Gather the Studiable instances into the cell array
        studiables{end+1,1} = SE.data{ii};

    % Check if data are a Series instance
    elseif isa(SE.data{ii}, "Series")
        % Walk recursively in the current Series instance
        studiables = [studiables; SE.data{ii}.walk()];

    end

end