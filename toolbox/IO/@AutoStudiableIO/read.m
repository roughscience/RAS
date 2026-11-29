function [S, h] = read(filename)
% read - Read data from a studiable file
%
% Syntax
%
%     [S, h] = read(filename)
%
% Description
%
%     read reads a studiable file and imports data into a suitable
%     instance.
%
% Input arguments
%
%     filename   string
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     S          Studiable with suitable class
%
% Example 1
%
%     % Read a Digital Surf .sur file
%     filename = "sandblasting.sur"
%     S = AutoStudiableIO.read(filename);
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
    filename string {mustBeFile}
    
end

% Get the file extension
[~, ~, extension] = fileparts(filename);
extension = string(lower(extractAfter(extension, ".")));

% List compatible classes for file reading
compatibleIOClasses = ["SurfaceIO", "ProfileIO", "ReflectanceIO"];

% Initialize list of available formats
availableFormats = [];

for IOClass = compatibleIOClasses
    % Get the list of available formats for each IO class
    getSupportedFormats = str2func(IOClass + ".supportedFormats");
    compatibleExtensions = getSupportedFormats();

    % Concatenate lists of available formats
    availableFormats = [availableFormats, compatibleExtensions];

    if ismember(extension, compatibleExtensions)
        % Create a function handle for the suitable reader method
        readFile = str2func(IOClass + ".read");

        % Read file with the suitable reader method
        [S, h] = readFile(filename);

        % Get out of method if reading is successful
        return;

    end

end

% Raise error if the file format is not supported
availableFormats = "." ...
    + sort(availableFormats);
error("RAS:FileReading:UnsupportedFileFormat", ...
      "File format not supported for reading. " ...
    + newline ...
    + "Supported formats: " ...
    + strjoin(availableFormats, ", ") ...
    + ".");
