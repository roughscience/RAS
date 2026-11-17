function S = rename(S, newName)
% rename - Modify the name of a Studiable-derived instance
%
% Syntax
%
%     S = S.rename(newName)
%
% Description
%
%     rename renames a Studiable-derived instance.
%
% Input arguments
%
%     S         Studiable
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     S         Studiable
%
% Example 1
%
%     % Modify the name of a Surface instance
%     S = Surface("Abrasion.sur");
%     S = S.rename("Polymer_Abrasion");
%
% See also: Studiable, Surface, Profile
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/11/2026

arguments
    S Studiable
    newName (1,1) string

end

% Modify the File filed of the Studiable instance
S.File = newName;
