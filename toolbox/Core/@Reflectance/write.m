function R  = write(R, varargin)
% write - Write data into a reflectance map file
%
% Syntax
%
%     write(R, filename)
%
% Description
%
%     write writes a Reflectance instance into a reflectance map file
%
% Input arguments
%
%     R        Reflectance object (Reflectance)
%     filename string
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     R        Reflectance object (Reflectance)
%
% Example 1
%
%     % Write a Reflectance instance R into a RAS .rmf file
%     R = Reflectance(512);
%     R.Z = rand(512);
%     filename = "sandblasting.rmf"
%     R.write(filename);
%
% See also: Reflectance, write_rmf
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 05/12/2025

% Check if file name is in input
if nargin == 2
    % If yes, use input filename
    filename = varargin{1};

elseif nargin == 1
    % If no, use S.File field for file name
    filename = R.File + ".rmf";
    
end

% Write Reflectance instance into file
R = ReflectanceIO.write(R, filename);