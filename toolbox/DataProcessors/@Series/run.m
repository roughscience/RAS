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
%     func      Anonymous function handle   Function to apply on each
%                                           element of the Series instance
%     varargin  Any                         Input arguments of the
%                                           anonymous function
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
%     % Apply removeform to a Series instance containing Surface instances
%     S1 = Surface("Abrasion.sur");
%     S2 = Surface("Skin.sur");
%     SE = Series();
%     SE = SE.push(S1);
%     SE = SE.push(S2);
%     f = @(x) x.removeform(3);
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

% Loop through data stored in the Series instance
for ii = 1:numel(SE.data)
    % Check if data are a Surface instance
    if isa(SE.data{ii}, "Studiable")
        % Apply function to the Surface instance
        % SE.data{ii} = func(SE.data{ii}, varargin{:});
        res = func(SE.data{ii}, varargin{:});
        SE.data{ii} = res;

    % Recursive loop through data stored inside the Series instance
    elseif isa(SE.data{ii}, "Series")
        % Extract data in the Series instance
        currentObj = SE.data{ii};

        for jj = 1:numel(currentObj.data)
            % Check if data are a Surface instance
            if isa(currentObj.data{jj}, "Studiable")
                % Apply function to the Surface instance
                currentObj.data{jj} = func(currentObj.data{jj}, ...
                    varargin{:});
                
            % Check if data are a Series instance
            elseif isa(currentObj.data{jj}, "Series")
                % Propagate function to the Series instance
                currentObj.data{jj} = currentObj.data{jj}.run(func, ...
                    varargin);

            end

        end
        
        % Gather results
        SE.data{ii} = currentObj;
        
    end

end

