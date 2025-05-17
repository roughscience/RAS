function [P, h] = read(PIO, filename)
% read - Read data from a profile topography file
%
% Syntax
%
%     [P, h] = read(PIO, filename)
%
% Description
%
%     read reads a profile topography file and imports data into a Profile
%     instance
%
% Input arguments
%
%     PIO      ProfileIO instance (ProfileIO)
%     filename string
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     P      Profile instance (Profile)
%     h      Structure
%
% Example 1
%
%     % Read a Digital Surf .pro file
%     filename = "skin.pro"
%     P = PIO.read(filename);
%
% See also: Surface, read_sur
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 29/03/2025

arguments
    PIO ProfileIO
    filename string {mustBeFile} 
end

% Determine file extension
nameSplit = strsplit(filename, '.');
extension = string(lower(nameSplit{end}));

% Select the suitable read method depending on detected file extension
switch extension
    case "pro"
        % Read Digital Surf .pro file
        [P, h] = PIO.read_pro(filename);
    otherwise
        % Raise error if used file format is not supported
        error("File format not supported for reading");

end