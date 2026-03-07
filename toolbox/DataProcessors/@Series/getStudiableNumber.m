function nStudiable = getStudiableNumber(SE)
% getStudiableNumber - Get the number of Studiable instances in a Series
% instance
%
% Syntax
%
%     nStudiable = SE.getstudiablenumber()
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
%     nStudiable  Double    Number of Studiable instances in the Series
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

% Initialize number of Studiable instances
nStudiable = 0;
for ii = 1:numel(SE.data)
    % Check if data are a Surface instance
    if isa(SE.data{ii}, "Studiable")
        % Apply function to the Surface instance
        nStudiable = nStudiable + 1;

    % Recursive loop through data stored inside the Series instance
    elseif isa(SE.data{ii}, "Series")
        % Extract data in the Series instance
        currentObj = SE.data{ii};

        for jj = 1:numel(currentObj.data)
            % Check if data are a Surface instance
            if isa(currentObj.data{jj}, "Studiable")
                % Apply function to the Studiable instance
                nStudiable = nStudiable + 1;

            % Check if data are a Series instance
            elseif isa(currentObj.data{jj}, "Series")
                % Propagate function to the Series instance
                nStudiable = nStudiable + ...
                    currentObj.data{jj}.getStudiableNumber();

            end

        end

    end
    
end