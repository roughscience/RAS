function SE = run(SE, func, varargin)
% run - Apply function to each element stored in a Series instance
%
% Syntax
%
%     SE = SE.run(func, varargin)
%
% Description
%
%     run applies a function to all element in a Series instance. If an
%     element in a Series instance is a sub-Series instance, run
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
%     % Apply removeForm to a Series instance containing Surface instances
%     S1 = Surface("Abrasion.sur");
%     S2 = Surface("Skin.sur");
%     SE = Series();
%     SE = SE.push(S1);
%     SE = SE.push(S2);
%     f = @(x) x.removeForm(3);
%     SE = SE.run(f);
%
% See also: Series, Surface, Profile
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 06/04/2025

arguments
    SE Series
    func function_handle

end

arguments (Repeating)
    varargin

end

% Apply function to all the Studiable instances in the Series instance
SE = SE.map(func, varargin{:});
