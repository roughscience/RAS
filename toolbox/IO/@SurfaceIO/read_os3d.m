function [S, h, I] = read_os3d(filename)
% read_os3d - Read data from a Digital Metrology .os3d file
%
% Syntax
%
%     [S, h, I] = SurfaceIO.read_os3d(filename)
%
% Description
%
%     read_os3d reads a topography file from a Digital Metrology .os3d file 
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
%     I                 uint8 array (M x N) if gray or (M x N x 3) if rgb
%
% Example 1
%
%     % Read a Digital Metrology .os3d file
%     filename = "sandblasting.os3d";
%     S = SurfaceIO.read_os3d(filename);
%
% See also: Surface, read
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 25/11/2026

arguments
    filename (1,1) string {mustBeFile}

end

% Define constant values
NON_MEASURED_VALUE = - realmax("single");
MAGIC = "OmniSurf3D";
MAGIC_LENGTH = strlength(MAGIC);
DEFAULT_Z_RESOLUTION = 1E-6; % In µm
DATE_INPUT_FORMAT = "yyyyMMdd-HHmmss";

% Open file
fid = fopen(filename, "rb", "ieee-le", "UTF-8");

% Check if file is opened
if fid == -1
    % Raise error if file is not opened
    error("RAS:File:FileCannotBeOpened", ...
          "Unable to open file " + filename + ".");

end

% Create header structure
h = struct;

% Read magic code
h.Magic = string(fread(fid, [1, MAGIC_LENGTH], "*char"));

if ~(h.Magic == MAGIC)
    % Raise error if the MAGIC code is not a listed MAGIC code
    error("RAS:File:CorruptedFile", ...
          "MAGIC string is not correct. File is corrupted.");

end

% Read header
h.nMajorVersion = fread(fid, 1, "int32");
h.nMinorVersion = fread(fid, 1, "int32");
h.nIdentificationStringLength = fread(fid, 1, "int32");
h.chArrayIdentification = string(fread(fid, ...
                                 [1 h.nIdentificationStringLength], ...
                                 "*char"));
h.nMeasureDateTimeStringLength = fread(fid, 1, "int32");
h.chArrayMeasureDateTime = string(fread(fid, ...
                                  [1 h.nMeasureDateTimeStringLength], ...
                                  "*char"));
h.nPointsAlongX = fread(fid, 1, "int32");
h.nPointsAlongY = fread(fid, 1, "int32");
h.dSpacingAlongXUM = fread(fid, 1, "double");
h.dSpacingAlongYUM = fread(fid, 1, "double");
h.dOriginXUM = fread(fid, 1, "double");
h.dOriginYUM = fread(fid, 1, "double");

% Trim leading blank characters
h.chArrayIdentification = strtrim(h.chArrayIdentification);

% Convert to datetime
h.chArrayMeasureDateTime = datetime(h.chArrayMeasureDateTime, ...
                                    InputFormat = DATE_INPUT_FORMAT);

% Compute map data length
dataLength = h.nPointsAlongX .* h.nPointsAlongY;

% Read height map
Z = fread(fid, dataLength, "float32");

% Replace invalid points to non-measured points (NaN)
Z(Z == NON_MEASURED_VALUE) = NaN;

% Reshape height map
Z = reshape(Z, h.nPointsAlongX, h.nPointsAlongY);

% Rotate map to get the correct orientation
Z = rot90(Z);

% Read if an image is contained in the file
h.hasImage = fread(fid, 1, "int8");

% Get image map if number of output arguments is higher than 3
if nargout >= 3
    if h.hasImage     
        % Read image map
        I = readImageLayer(fid);

    else
        % Raise error if the file does not contain image layer
        error("RAS:File:NoImageLayer", ...
              "The file does not contain an image layer");

    end

end

% Close file
fclose(fid);

% Create Surface instance
S = Surface();

% Fill Surface instance with header and data
[~, filename] = fileparts(filename);
S.File = filename;
S.Nx = h.nPointsAlongX;
S.x0 = h.dOriginXUM;
S.dx = h.dSpacingAlongXUM;
S.xUnit = "µm";
S.Ny = h.nPointsAlongY;
S.y0 = h.dOriginYUM - (S.Ny -  1) .* h.dSpacingAlongYUM;
S.dy = h.dSpacingAlongYUM;
S.yUnit = "µm";
S.Z = Z;
S.dz = DEFAULT_Z_RESOLUTION;
S.zUnit = "µm";

end

%% Helper function
function I = readImageLayer(fid)
% Read and format the image layer

% Read byte stream containing image map
byteStream = fread(fid, Inf, "*uint8");
jStream = java.io.ByteArrayInputStream(byteStream);
jImage = javax.imageio.ImageIO.read(jStream);

% Get lateral dimensions of image
imageWidth = jImage.getWidth();
imageHeight = jImage.getHeight();

% Normalize image to 3-bytes format (MxNx3)
% without alpha (transparency) layer
img = java.awt.image.BufferedImage(imageWidth, imageHeight, ...
                            java.awt.image.BufferedImage.TYPE_3BYTE_BGR);
g = img.createGraphics();
g.drawImage(jImage, 0, 0, []);
g.dispose();

% Get image map
I = typecast(img.getRaster().getDataBuffer().getData(), "uint8");

% Reshape image map
I = permute(reshape(I, [3, imageWidth, imageHeight]), [3, 2, 1]);

% Permute image channels from BGR to RGB
I = I(:, :, [3, 2, 1]);

% If all image channels share the same value, only keep the first
% channel, i.e., a gray image
if all(I(:,:,1) == I(:,:,2), "all") && all(I(:,:,1) == I(:,:,3), "all")
    I = I(:,:,1);

end

end