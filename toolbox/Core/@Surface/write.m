function write(S, varargin)
% write - Write data into a surface topography file
%
% Syntax
%
%     write(S, filename)
%
% Description
%
%     write writes a Surface instance into a topography file
%
% Input arguments
%
%     S        Surface object (Surface)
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
%     % Write a Surface instance S into a Digital Surf .sur file
%     S = Surface(512);
%     S.Z = rand(512);
%     filename = sandblasting.sur
%     S.write(filename);
%
% See also: Surface, write_sur

% Check if file name is in input
if nargin == 2
    % If yes, use input filename
    filename = varargin{1};

elseif nargin == 1
    % If no, use S.File field for file name
    filename = char(S.File);
    filename = string([filename(1:end-1), '.sur']);
    
end

% Create a SurfaceIO instance
SIO = SurfaceIO();

% Write Surface instance into file
SIO.write(S, filename);