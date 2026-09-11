function [S, h] = read_sur(filename)
% read_sur - Read data from a Digital Surf .sur file
%
% Syntax
%
%     [S, h] = SurfaceIO.read_sur(filename)
%
% Description
%
%     read_sur reads a topography file from a Digital Surf .sur file 
%     and imports data into a Surface instance.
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
%     filename = "sandblasting.sur";
%     S = SurfaceIO.read_sur(filename);
%
% See also: Surface, read
%
% References: 
%
%     This file is a modified version of code written by Eike Foremny
%     (2017) and extended by Thierry Tison (2018)
%     Copyright (c) 2017, Eike Foremny
%
%     See also the following link:
%     Eike Foremny (2026). read surf file
%     (https://fr.mathworks.com/matlabcentral/fileexchange/61731-read-surf-file),
%     MATLAB Central File Exchange
%
%     See the "read_sur_license.md" file for license notice
%
% Author: R. Guibert
% Date: 29/03/2025

arguments
    filename string {mustBeFile}

end

%% Core .sur file reading
% Open file to read
fid = fopen(filename, "r");

% Check if file is opened
if ~fid
    error("Unable to open file " + filename + ".");

end

% Create header structure
h = struct;

% Reading file header
h.signature           = freadChar(fid, 12);

% 0 for PC 257($0101) for a MAC
h.format              = fread(fid, 1, 'int16');

% Number of objects
h.objNum              = fread(fid, 1, 'int16');
if h.objNum>1
    warning("Multiple objects case not currently implemented.");

end

% Mountains .sur format version
h.version             = fread(fid, 1, 'int16');

% Object type
TxTconv={'1: Profile', ...
         '2: Surface', ...
         '3: Binary image', ...
         '4: Series of profiles', ...
         '5: Series of surfaces', ...
         '6: Meridian disc', ...
         '7: Multilayer Profile', ...
         '8: MultiLayer Surface', ...
         '9: Parallel Disc (not implemented yet)', ...
         '10: Intensity image', ...
         '11: Intensity surface (deprecated)', ...
         '12: RGB image', ...
         '13: RGB surface (deprecated)', ...
         '14: Force curve', ...
         '15: Series of force curves', ...
         '16: RGB intensity surface (Surface + Image)'};
h.objType             = TxTconv{fread(fid, 1, 'int16')};

% Object Name
h.objName             = deblank(freadChar(fid, 30));

% Name of the operator who made measurement
h.operatorName        = deblank(freadChar(fid, 30));

% Number of layers
h.pSize               = fread(fid, 1, 'int16');

% Acquisition type /82/
TxTconv={'0: unknown', ...
         '1: contact stylus', ...
         '2: scanning optical gauge', ...
         '3: thermocouple', ...
         '4: unknown', ...
         '5: contact stylus with skid', ...
         '6: AFM', ...
         '7: STM', ...
         '8: video', ...
         '9: interferometer', ...
         '10: structured light projection'};
h.acquisitionType     = TxTconv{fread(fid, 1, 'int16') + 1};

% Range type
TxTconv={'0: normal','1: high range (with Z stage)'};
h.rangeType           = TxTconv{fread(fid, 1, 'int16') + 1};

% Special points /86/  0: normal,1: saturations and non-measured points 
% are handled.
% Zmin and Zmax are set, the high saturation is coded as Zmax+1,
% the low saturation is coded as Zmin-1 and the non-measured points are 
% coded as Zmin-2
TxTconv={'0: Normal', ...
         '1: Saturations and non-measured points handled'};
h.specialPoints       = TxTconv{fread(fid, 1, 'int16') + 1};

% Height type
TxTconv={'0: relative heights', ...
         '1: absolute heights'};
h.typeHeights         = TxTconv{fread(fid, 1, 'int16') + 1};

% Introduce in 2001
h.gaugeResolution     = fread(fid, 1, 'float32');

% Size in point of W (spectral) axis
h.WSize               = freadChar(fid, 4);

% 16 or 32 bits signed point format /98/
h.pointsFmt           = fread(fid, 1, 'int16');

% Lowest height value. This value is recalculated at loading, except if
% fieldname specialPoints is 1.
h.zMin                = fread(fid, 1, 'int32');

% Highest height value. This value is recalculated at loading, except if 
% fieldname specialPoints is 1.
h.zMax                = fread(fid, 1, 'int32');

% Number of points in a line
h.xPoints             = fread(fid, 1, 'int32');

% Number of lines
h.yPoints             = fread(fid, 1, 'int32');

% Total number of points
h.totalNumberOfPoints = fread(fid, 1, 'int32');

% Distance between two points in X(Y,Z) expressed in the X(Y,Z) Step unit 
% (field xStepUnit, y...)
% /120/
% h.xSpacing            = round(fread(fid, 1, 'float32') * 1e6) / 1e6; 
% h.ySpacing            = round(fread(fid, 1, 'float32') * 1e6) / 1e6;
h.xSpacing            = fread(fid, 1, 'float32');
h.ySpacing            = fread(fid, 1, 'float32');
h.zSpacing            = fread(fid, 1, 'float32');

% Name of X(,Y,Z) Axis ( usually 'X' 'Y' 'Z')
% /132/
h.xName               = deblank(freadChar(fid, 16));
h.yName               = deblank(freadChar(fid, 16));
h.zName               = deblank(freadChar(fid, 16));

% Unit in which the X(,Y,Z) Spacing is expressed.
% /180/
h.xStepUnit           = deblank(freadChar(fid, 16));
h.yStepUnit           = deblank(freadChar(fid, 16));
h.zStepUnit           = deblank(freadChar(fid, 16));

% Unit in which the X(,Y,Z) length is expressed.
% /228/
h.xLengthUnit         = deblank(freadChar(fid, 16));
h.yLengthUnit         = deblank(freadChar(fid, 16));
h.zLengthUnit         = deblank(freadChar(fid, 16));

% Ratio between the X(,Y,Z) length unit and the X(,Y,Z) spacing unit
% (must be 1 or 1000)
% /276/
h.xUnitRatio          = fread(fid, 1, 'float32');
h.yUnitRatio          = fread(fid, 1, 'float32');
h.zUnitRatio          = fread(fid, 1, 'float32');

% must be 0 /288/
h.imprint             = fread(fid, 1, 'int16'); 

% Has the map been inverted after the measurement?
% 0: not inverted,
% 1: height inversion,
% 2: left-right flip with height inversion,
% 3: top-bottom flip and height inversion
h.inverted            = fread(fid,1,'int16');

% Has the map been levelled after the measurement?
% 0: no,
% 1: yes using the Least Square method,
% 2: yes using the Minimum Zone method
h.levelled            = fread(fid,1,'int16');

% obsolete, must be 0
freadChar(fid,12);       

% Starting time of measurement
% /306/
h.startSeconds        = fread(fid, 1, 'int16');
h.startMinutes        = fread(fid, 1, 'int16');
% must be between 0 and 23
h.startHours          = fread(fid, 1, 'int16'); 
h.startDays           = fread(fid, 1, 'int16');
h.startMonths         = fread(fid, 1, 'int16');
% must be on 4 digits
h.startYears          = fread(fid, 1, 'int16');
% must be 0
h.startWeekDay        = fread(fid, 1, 'int16');
% in seconds
h.measurementDuration = fread(fid, 1, 'float32'); 

% If the file is uncompressed ("DIGITAL SURF" signature), the field is 
% obsolete
% If the file is compressed ("DSCOMPRESSED" signature), the field specify
% the length of the compressed data.
% /324/
if strcmp(h.signature, 'DIGITAL SURF')
    %  obsolete, for file position indicator
    h.cprDataSize         = 0;
    freadChar(fid, 10);

else
    % obsolete, for file position indicator
    h.cprDataSize         = fread(fid, 1, 'uint32');
    freadChar(fid, 6);

end
% Size of the comment zone after the SURF header. Must be 0 if no comment
h.commentSize         = fread(fid, 1, 'int16');

% Size of the private zone after the header. This zone is used by some
% Digital Surf programs. Must be 0 if not used
h.privateSize         = fread(fid, 1, 'int16');

% 128 bytes useable by the client
h.clientZone          = freadChar(fid, 128);

% Start position in X(,Y,Z) expressed in X(,Y,Z) length unit.
% /466/
h.xOffset             = fread(fid, 1, 'float32');
h.yOffset             = fread(fid, 1, 'float32');
h.zOffset             = fread(fid, 1, 'float32');

% Distance between two elements of a series.  (used only with series)
% /478/
h.tSpacing            = fread(fid, 1, 'float32');

% Start position in T, expressed in T step unit. (used only with series)
h.tOffset             = fread(fid, 1, 'float32');

% Name of the T AXIS. (used only with series)
h.tAxisName           = deblank(freadChar(fid, 13));

% Unit in which the T Spacing is expressed. (used only with series)
h.tStepUnit           = deblank(freadChar(fid, 13));

% Area of the length defined in fieldname 'commentSize', with printable
% ASCII characters
% This area does not exist if fieldname 'commentSize' is 0
% /512/
h.comment             = freadChar(fid, h.commentSize);

% Area of length defined in fieldname 'privateSize', with bytes
% This area does not exist if fieldname 'privateSize' is 0
h.private             = freadChar(fid, h.privateSize);

%% Datapoints zone
% /512 + Header.comment + Header.private/
pointsFmt = sprintf('int%2d', h.pointsFmt);
if strcmp(h.signature, 'DIGITAL SURF')
    % Read uncompressed datapoints and reshape into 2D Matrix
    [Z, counts] = fread(fid, [h.xPoints, h.yPoints], pointsFmt);

    if counts~=h.totalNumberOfPoints
        warning("Read "+ counts + ...
            " points on a total of " + h.totalNumberOfPoints);

    end

else
    % Compressed (zip) data points => decompression needed.
    nStream = fread(fid, 1, 'uint32');
    if nStream == 1
        rawDatLength = fread(fid, 1, 'uint32');
        zipDatLength = fread(fid, 1, 'uint32');
        [zipdat,counts] = fread(fid, zipDatLength, 'uint8=>uint8');
        if counts ~= zipDatLength
            warning("Read " + counts + ...
                " points on a total of " + zipDatLength);

        end
        Z = decodeZLib(zipdat);
        if length(Z) ~= rawDatLength
            warning("unzip " + length(Z) + ...
                " points on a total of " + rawDatLength);

        end

        % Altitude data (no scale)
        Z = double(typecast(Z, pointsFmt)');

    else
        error("Compressed Surf file with multiple" ...
            + " streams not yet implemented")

    end

end

% Z treatment
% Saturated and unmeasured points
% The high saturation is coded as Zmax+1
% The low saturation is coded as Zmin-1
% The non-measured points are coded as Zmin-2
indSatH = Z == h.zMax + 1;

if sum(indSatH)>0
    fprintf(2,'    %d high saturation points have been suppressed.\n',...
        sum(indSatH));

end

Z(indSatH) = NaN;

indSatL = Z == h.zMin - 1;

if sum(indSatL)>0

end

Z(indSatL) = NaN;

indNM = Z == h.zMin - 2;

Z(indNM) = NaN;
% Reshape to surface
Z = reshape(Z, [h.xPoints, h.yPoints])';

% Scale datapoints without Offset
Z = Z * h.zSpacing;
fclose(fid);

% Create empty Surface instance
S = Surface();

% Fill Surface instance with header and data
[~, filename] = fileparts(filename);
S.File = string(filename);
S.Nx = h.xPoints;
S.x0 = h.xOffset;
S.dx = h.xSpacing .* 1E3;
S.Xunit = "µm";
S.Ny = h.yPoints;
S.y0 = h.yOffset;
S.dy = h.ySpacing .* 1E3;
S.Yunit = "µm";
S.dz = h.zSpacing .* 1E3;
S.Z = Z .* 1E3;
S.Zunit = "µm";
S.NMPpercent = 100 .* sum(isnan(S.Z), 'all') ./ (S.Ny .* S.Nx);

end

%% Helper functions
function str = freadChar(fid, bytes)
% Read char array until first '\0'

str = char(fread(fid, bytes, 'char')');
tmp = strfind((str), (char(0)));

if ~isempty(tmp)
    str = str(1:tmp(1));
    
end

% Fix encoding
str = strrep(str, 'æ', 'µ');

end

function output = decodeZLib(input)
% Decode input using zlib

% Initialize buffer
buffer = java.io.ByteArrayOutputStream();
zlib = java.util.zip.InflaterOutputStream(buffer);

% Decode input
zlib.write(input, 0, numel(input));
zlib.close();
output = typecast(buffer.toByteArray(), 'uint8')';

end