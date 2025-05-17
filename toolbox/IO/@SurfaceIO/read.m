function [S, h] = read(filename)
% read - Read data from a surface topography file
%
% Syntax
%
%     [S, h] = read(SIO, filename)
%
% Description
%
%     read reads a topography file and imports data into a Surface instance
%
% Input arguments
%
%     SIO      SurfaceIO instance (SurfaceIO)
%     filename string
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     S      Surface instance (Surface)
%     h      Structure
%
% Example 1
%
%     % Read a Digital Surf .sur file
%     filename = "sandblasting.sur"
%     S = SurfaceIO.read(filename);
%
% Example 2
%
%     % Read an Alicona .al3d file
%     filename = "steelsurface.al3d"
%     S = SurfaceIO.read(filename);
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

% Determine file extension
nameSplit = strsplit(filename, '.');
extension = string(lower(nameSplit{end}));

% Select the suitable read method depending on detected file extension
switch extension
    case "sur"
        % Read Digital Surf .sur file
        [S, h] = SurfaceIO.read_sur(filename);

    case "dat"
        % Read Zygo .dat file
        [S, h] = SurfaceIO.read_zygodat(filename);

    case "al3d"
        % Read Alicona .al3D file
        [S, h] = SurfaceIO.read_al3d(filename);

    case "opd"
        % Read Bruker .opd file
        [S, h] = SurfaceIO.read_opd(filename);

    % case "txt"
    %     % Read .txt file
    %     [S, h] = SurfaceIO.read_txt(filename);
        
    otherwise
        % Raise error if used file format is not supported
        error("File format not supported for reading");

end