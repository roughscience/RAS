function [S, h] = read(filename)
% read - Read data from a surface topography file
%
% Syntax
%
%     [S, h] = SurfaceIO.read(filename)
%
% Description
%
%     read reads a topography file and imports data into a Surface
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
%     S         Surface
%     h         structure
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
    
    case "nms"
        % Read NanoFocus .nms file
        [S, h] = SurfaceIO.read_nms(filename);

    case "opd"
        % Read Bruker .opd file
        [S, h] = SurfaceIO.read_opd(filename);

    case "os3d"
        % Read Digital Metrology .os3d file
        [S, h] = SurfaceIO.read_os3d(filename);

    case "plu"
        % Read Sensorfar .plu file
        [S, h] = SurfaceIO.read_plu(filename);

    case "plux"
        % Read Sensorfar .plux file
        [S, h] = SurfaceIO.read_plux(filename);
    
    case "sdf"
        % Read ISO 25178-71 standard .sdf file
        [S, h] = SurfaceIO.read_sdf(filename);

    case "xyz"
        % Read generic .xyz file
        [S, h] = SurfaceIO.read_xyz(filename);

    case "x3p"
        % Read OpenGPS .x3p file
        [S, h] = SurfaceIO.read_x3p(filename);

    case {"vk3"; "vk4"; "vk6"; "vk7"}
        % Read Keyence .vk3, .vk4, .vk6, or .vk7 files
        [S, h] = SurfaceIO.read_vk(filename);

    case "tmd"
        % Read TrueMap .tmd file
        [S, h] = SurfaceIO.read_tmd(filename);

    case "zmg"
        % Read KLA Zeta .zmg file
        [S, h] = SurfaceIO.read_zmg(filename);
        
    otherwise
        % Raise error if used file format is not supported
        error("RAS:FileReading:UnsupportedFileFormat", ...
              "File format not supported for reading");

end