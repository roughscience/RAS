function [R, h] = read(filename)
% read - Read data from a reflectance map file
%
% Syntax
%
%     [R, h] = ReflectanceIO.read(RIO, filename)
%
% Description
%
%     read reads a reflectance map file and imports data into a Reflectance
%     instance.
%
% Input arguments
%
%     RIO       ReflectanceIO
%     filename  string
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     R         Reflectance
%     h         structure
%
% Example 1
%
%     % Read a RAS .rmf file
%     filename = "steel_roll.rmf"
%     R = ReflectanceIO.read(filename);
%
% See also: Reflectance, read_rmf
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 04/12/2025

arguments
    filename string {mustBeFile}
    
end

% Get the file extension
[~, ~, extension] = fileparts(filename);
extension = string(lower(extractAfter(extension, ".")));

% Determine the expected reader method name
readerMethod = "read_" + extension;

% Get the names of all available reader methods
metaclass = meta.class.fromName("ReflectanceIO");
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
readFile = str2func("ReflectanceIO." + readerMethod);

% Read file with the suitable reader method
[R, h] = readFile(filename);
