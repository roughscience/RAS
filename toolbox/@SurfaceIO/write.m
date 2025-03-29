function write(SIO, S, filename)

arguments
    SIO SurfaceIO
    S Surface
    filename string 
end

nameSplit = strsplit(filename, '.');
extension = string(lower(nameSplit{end}));

switch extension
    case "sur"
        SIO.write_sur(S, filename);
    otherwise
        error("File format not supported for writing");

end