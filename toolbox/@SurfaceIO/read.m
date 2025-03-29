function S = read(SIO, filename)

arguments
    SIO SurfaceIO
    filename string {mustBeFile} 
end

nameSplit = strsplit(filename, '.');
extension = lower(nameSplit{end});

switch extension
    case 'sur'
        % data = readSurf(filename, noprint);
        % data = read_sur(filename);
        S = SIO.read_sur(filename);
    case 'dat'
        % data = readzygo(filename, noprint);
    case 'al3d'
        % data = readalicona(filename, noprint);
    case 'opd'
        % data = readbruker(filename, noprint);
    case 'txt'
        % data = readSurf(filename, noprint);
end