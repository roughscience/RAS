function write(S, varargin)

if nargin == 2 
    filename = varargin{1};
elseif nargin == 3
    filename = char(S.File);
    filename = string([filename(1:end-1), '.sur']);
end

SIO = SurfaceIO();
SIO.write(S, filename);