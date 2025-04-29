function [S, h] = read(ASIO, filename)
% read - Read data from a studiable file
%
% Syntax
%
%     [S, h] = read(ASIO, filename)
%
% Description
%
%     read reads a studiable file and imports data into a suitable instance
%
% Input arguments
%
%     ASIO      AutoStudiableIO instance (AutoStudiableIO)
%     filename string
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     S      Studiable instance with suitable class (Studiable)
%
% Example 1
%
%     % Read a Digital Surf .sur file
%     filename = "sandblasting.sur"
%     S = ASIO.read(filename);
%
% See also: AutoStudiableIO
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 29/04/2025

arguments
    ASIO AutoStudiableIO
    filename string {mustBeFile} 
end

% Determine file extension
nameSplit = strsplit(filename, '.');
extension = string(lower(nameSplit{end}));

% Select the suitable read method depending on detected file extension
switch extension
    case ["sur", "dat", "al3d", "opd", "txt"]
        SIO = SurfaceIO();
        [S, h] = SIO.read(filename);
    case "pro"
        PIO = ProfileIO();
        [S, h] = PIO.read(filename);
    otherwise
        % Raise error if used file format is not supported
        error("File format not supported for reading");

end