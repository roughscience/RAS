function SE = map(SE, func, varargin)
% map - Apply function to each element stored in a Series instance
%
% Syntax
%
%     SE = SE.map(func, varargin)
%
% Description
%
%     map applies a function to all element in a Series instance. If an
%     element in a Series instance is a sub-Series instance, map
%     propagates function recursively to the sub-Series instance.
%
% Input arguments
%
%     SE        Series
%     func      function_handle   Function to apply on each
%                                 element of the Series instance
%     varargin  Any               Input arguments of the anonymous function
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     SE    Series
%
% Example 1
%
%     % Apply the removeForm method to a Series instance containing
%     % Surface instances
%     S1 = Surface("Abrasion.sur");
%     S2 = Surface("Skin.sur");
%     SE = Series();
%     SE = SE.push(S1);
%     SE = SE.push(S2);
%     f = @(x) x.removeForm(3);
%     SE = SE.map(f);
%
% See also: Series, walk, Surface, Profile
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 27/12/2026

arguments
    SE Series
    func function_handle

end

arguments (Repeating)
    varargin

end

% Loop through Studiable instances stored in the Series instance
for ii = 1:numel(SE.data)
    % Check if data are a Surface instance
    if isa(SE.data{ii}, "Studiable")
        % Apply function to the current Studiable instance
        SE.data{ii} = func(SE.data{ii}, varargin{:});

    elseif isa(SE.data{ii}, "Series")
        % Recursively call the map method with the current Series instance
        SE.data{ii} = SE.data{ii}.map(func, varargin{:});

    end

end
