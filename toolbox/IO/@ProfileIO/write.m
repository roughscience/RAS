function P = write(PIO, P, filename)
% write - Write data into a profile topography file
%
% Syntax
%
%     write(PIO, P, filename)
%
% Description
%
%     write writes a Profile instance into a profile topography file
%
% Input arguments
%
%     PIO      ProfileIO instance (ProfileIO)
%     P        Profile instance (Profile)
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
%     % Write a Profile instance P into a Digital Surf .pro file
%     P = Profile(512);
%     P.Z = rand(512,1);
%     filename = "skin.pro"
%     PIO.write(P, filename);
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
    PIO ProfileIO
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
        P = PIO.write_pro(P, filename);
    otherwise
        % Raise error if used file format is not supported
        error("File format not supported for writing");

end