function P = write(P, filename)
% write - Write data into a profile topography file
%
% Syntax
%
%     write(P, filename)
%
% Description
%
%     write writes a Profile instance into a profile topography file
%
% Input arguments
%
%     P        Profile instance (Profile)
%     filename string
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     P        Profile instance (Profile)
%
% Example 1
%
%     % Write a Profile instance P into a Digital Surf .pro file
%     P = Profile(512);
%     P.Z = rand(512,1);
%     filename = "skin.pro"
%     P.write(filename);
%
% See also: Profile, write_pro

arguments
    P Profile
    filename string = P.File + ".pro"; 
end

% Write Profile instance into file
P = ProfileIO.write(P, filename);