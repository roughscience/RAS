function [S, h] = read(SIO, filename)

arguments
    SIO SurfaceIO
    filename string {mustBeFile} 
end

nameSplit = strsplit(filename, '.');
extension = string(lower(nameSplit{end}));

switch extension
    case "sur"
        [S, h] = SIO.read_sur(filename);
    case "dat"
        [S, h] = SIO.read_zygodat(filename);
    case "al3d"
        [S, h] = SIO.read_al3d(filename);
    case "opd"
        [S, h] = SIO.read_opd(filename);
    case "txt"
        [S, h] = SIO.read_txt(filename);
    otherwise
        error("File format not supported for reading");
end