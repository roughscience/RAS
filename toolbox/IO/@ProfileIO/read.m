function [P, h] = read(filename)
% read - Read data from a profile topography file
%
% Syntax
%
%     [P, h] = ProfileIO.read(filename)
%
% Description
%
%     read reads a profile topography file and imports data into a Profile
%     instance.
%
% Input arguments
%
%     filename  string
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     P         Profile
%     h         structure
%
% Example 1
%
%     % Read a Digital Surf .pro file
%     filename = "skin.pro"
%     P = ProfileIO.read(filename);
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
    filename string {mustBeFile} 
    
end

% Get the file extension
[~, ~, extension] = fileparts(filename);
extension = string(lower(extractAfter(extension, ".")));

% Determine the expected reader method name
readerMethod = "read_" + extension;

% Get the names of all available reader methods
metaclass = meta.class.fromName("ProfileIO");
classMethods = string({metaclass.MethodList.Name});
readerMethods = classMethods(startsWith(classMethods, "read_"));

if ~any(readerMethods == readerMethod)
    % Raise error if the file format is not supported
    availableFileFormats = "." ...
        + sort(extractAfter(readerMethods, "read_"));
    error("RAS:FileReading:UnsupportedFileFormat", ...
        "File format not supported for reading. " ...
        + newline ...
        + "Supported formats: " ...
        + strjoin(availableFileFormats, ", ") ...
        + ".");

end

% Create a function handle for the suitable reader method
readFile = str2func("ProfileIO." + readerMethod);

% Read file with the suitable reader method
[P, h] = readFile(filename);
