function [S, h, I, ILaser, Laser] = read_vk6(filename)
% read_vk6 - Read data from a Keyence .vk6 file
%
% Syntax
%
%     [S, h, I, ILaser, Laser] = SurfaceIO.read_vk6(filename)
%
% Description
%
%     read_vk6 reads a topography file from a Keyence .vk6 file
%     and imports data into a Surface instance.
%
% Input arguments
%
%     filename          string
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     S                 Surface
%     h                 structure
%     I                 uint8 array (M x N x 3) representing image map
%     ILaser            uint8 array (M x N x 3) representing image + laser
%                       map
%     Laser             double array (M x N) representing laser map
%
% Example 1
%
%     % Read a Keyence .vk6 file
%     filename = "sandblasting.vk6";
%     S = SurfaceIO.read_vk6(filename);
%
% Example 2
%
%     % Read a Keyence .vk6 file (including image I)
%     filename = "sandblasting.vk6";
%     [S, h, I] = SurfaceIO.read_vk6(filename);
%
% Example 3
%
%     % Read a Keyence .vk6 file (including image I, image + laser map IL
%     and laser map L)
%     filename = "sandblasting.vk6";
%     [S, h, I, IL, L] = SurfaceIO.read_vk6(filename);
%
% See also: Surface, read
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 29/11/2026

arguments
    filename (1,1) string {mustBeFile}

end

% Read .vk6 file
if nargout >= 3
    % Read all data from data file
    [S, h, I, ILaser, Laser] = SurfaceIO.parse_vk(filename);

else
    % Read only height map data and metadata from data file
    [S, h] = SurfaceIO.parse_vk(filename);

end
