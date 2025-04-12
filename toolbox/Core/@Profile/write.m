function write(P, varargin)
% write - Write data into a profile topography file
%
% Syntax
%
%     write(P, filename)
%
% Description
%
%     write writes a Surface instance into a topography file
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
%     None
%
% Example 1
%
%     % Write a Profile instance P into a Digital Surf .pro file
%     P = Surface(512);
%     P.Z = rand(512,1);
%     filename = "skin.pro"
%     P.write(filename);
%
% See also: Profile, write_pro

% Check if file name is in input
if nargin == 2
    % If yes, use input filename
    filename = varargin{1};

elseif nargin == 1
    % If no, use S.File field for file name
    filename = char(S.File);
    filename = string([filename(1:end-1), '.sur']);
    
end

% Create a ProfileIO instance
PIO = ProfileIO();

% Write Profile instance into file
PIO.write(P, filename);