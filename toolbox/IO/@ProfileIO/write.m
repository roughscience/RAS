function P = write(P, filename)
% write - Write data into a profile topography file
%
% Syntax
%
%     P = ProfileIO.write(P, filename)
%
% Description
%
%     write writes a Profile instance into a profile topography file.
%
% Input arguments
%
%     P         Profile
%     filename  string
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     P         Profile
%
% Example 1
%
%     % Write a Profile instance P into a Digital Surf .pro file
%     P = Profile(512);
%     P.Z = rand(512,1);
%     filename = "skin.pro"
%     ProfileIO.write(P, filename);
%
% See also: Profile, write_pro
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 12/04/2025

arguments
    P Profile
    filename string
    
end

% Determine file extension
nameSplit = strsplit(filename, '.');
extension = string(lower(nameSplit{end}));

% Select the suitable write method depending on detected file extension
switch extension
    case "pro"
        % Write data in a Digital Surf .pro file
        P = ProfileIO.write_pro(P, filename);

    otherwise
        % Raise error if export file format is not supported
        error("RAS:FileWriting:UnsupportedFormat", ...
              "File format not supported for writing");

end
