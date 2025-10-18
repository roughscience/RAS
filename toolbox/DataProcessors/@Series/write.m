function SE = write(SE, varargin)
% write - Write data into a surface topography file
%
% Syntax
%
%     write(SE, filename)
%
% Description
%
%     write writes a Series instance into a series file
%
% Input arguments
%
%     SE        Series object (Series)
%     filename string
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
%     % Write a Series instance S into a Digital Surf .ssur file
%     S = Surface(512);
%     S.Z = rand(512);
%     SE = Series(S);
%     filename = "sandblasting.ssur"
%     SE.write(filename);
%
% See also: Series, write_ssur
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/10/2025

% Check if file name is in input
if nargin == 2
    % If yes, use input filename
    filename = varargin{1};

elseif nargin == 1
    % If no, use S.File field for file name
    filename = "unnamed.ssur";
    
end

% Write Series instance into file
SE = SeriesIO.write(SE, filename);