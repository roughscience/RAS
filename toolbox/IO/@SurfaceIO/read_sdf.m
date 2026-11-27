function [S, h] = read_sdf(filename)
% read_sdf - Read data from an ISO 25178-71 standard .sdf file
%
% Syntax
%
%     [S, h] = SurfaceIO.read_sdf(filename)
%
% Description
%
%     read_sdf reads a topography file from a .sdf file (binary or ASCII)
%     as defined in the ISO 25178-71 standard and imports data into a
%     Surface instance.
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
%
% Example 1
%
%     % Read an ISO 25178-71 standard .sdf file
%     filename = "sandblasting.sdf";
%     S = SurfaceIO.read_sdf(filename);
%
% See also: Surface, read
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 23/11/2026

arguments
    filename (1,1) string {mustBeFile}

end

% Define constants
UNIT_SCALING_FACTOR = 1E6; % From m to µm
MAGIC_LENGTH = 8;
MAGIC_ISO1_ASCII = "aISO-1.0";
MAGIC_ISO2_ASCII = "aISO-2.0";
MAGIC_ISO1_BINARY = "bISO-1.0";
MAGIC_ISO2_BINARY = "bISO-2.0";
DEFAULT_Z_RESOLUTION = 1E-9; % In m

% Open file to read
fid = fopen(filename, "r");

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

% Route file to suitable file reader
if ismember(h.Magic, [MAGIC_ISO1_BINARY, MAGIC_ISO2_BINARY])
    % Read a binary sdf file
    [Z, h] = read_sdf_binary(fid, h);

elseif ismember(h.Magic, [MAGIC_ISO1_ASCII, MAGIC_ISO2_ASCII])
    % Read an ASCII sdf file
    [Z, h] = read_sdf_ascii(fid, h);

else
    % Raise error if the MAGIC code is not a listed MAGIC code
    error("RAS:File:CorruptedFile", ...
          "MAGIC string is not correct. File is corrupted.");

end

% Rescale height map
Z = Z .* h.Zscale .* UNIT_SCALING_FACTOR;

% Close file
fclose(fid);

% Create Surface instance
S = Surface();

% Fill Surface instance with header and data
[~, filename] = fileparts(filename);
S.File = filename;
S.Nx = h.NumPoints;
S.x0 = 0;
S.dx = h.Xscale .* UNIT_SCALING_FACTOR;
S.xUnit = "µm";
S.Ny = h.NumProfiles;
S.y0 = - (S.Ny - 1) .* h.Yscale .* UNIT_SCALING_FACTOR;
S.dy = h.Yscale .* UNIT_SCALING_FACTOR;
S.yUnit = "µm";
S.Z = Z;

if h.Zresolution == -1
    % If Zresolution value equals -1, set to default Z-resolution
    S.dz = DEFAULT_Z_RESOLUTION .* UNIT_SCALING_FACTOR;

else
    % Else, use the Zresolution value from header
    S.dz = h.Zresolution .* UNIT_SCALING_FACTOR;

end

S.zUnit = "µm";

end

%% Helper functions
function [Z, h] = read_sdf_binary(fid, h)
% Read a binary sdf file

% Read manufacturer ID
MANUFACTURER_ID_SIZE = 10;
h.ManufactID = string(fread(fid, [1 MANUFACTURER_ID_SIZE], "*char"));
h.ManufactID = decodeManufacturerID(h.ManufactID);

% Read dates
DATE_SIZE = 12;
h.CreateDate = fread(fid, [1 DATE_SIZE], "*char");
h.ModDate = fread(fid, [1 DATE_SIZE], "*char");

% Format dates
h.CreateDate = decodeDate(h.CreateDate);
h.ModDate = decodeDate(h.ModDate);

% Get number of points and profiles
MAGIC_ISO1_BINARY = "bISO-1.0";
MAGIC_ISO2_BINARY = "bISO-2.0";

if h.Magic == MAGIC_ISO1_BINARY
    h.NumPoints = fread(fid, 1, "uint16");
    h.NumProfiles = fread(fid, 1, "uint16");

elseif h.Magic == MAGIC_ISO2_BINARY
    h.NumPoints = fread(fid, 1, "uint32");
    h.NumProfiles = fread(fid, 1, "uint32");

end

% Read resolutions
h.Xscale = fread(fid, 1, "double");
h.Yscale = fread(fid, 1, "double");
h.Zscale = fread(fid, 1, "double");
h.Zresolution = fread(fid, 1, "double");

% Read height map type and format data type for MATLAB
h.Compression = fread(fid, 1, "uint8");
dataType = fread(fid, 1, "uint8");
dataTypeValue = [3 4 5 6 7];
dataTypePrecision = ["float32" "int8", "int16", "int32", "double"];
dataTypeDictionary = dictionary(dataTypeValue, dataTypePrecision);
h.DataType = dataTypeDictionary(dataType);
h.CheckType = fread(fid, 1, "uint8");

% Compute map data length
dataLength = h.NumPoints .* h.NumProfiles;

% Read height map
Z = fread(fid, dataLength, h.DataType);

% Replace invalid points to non-measured points (NaN)
dataTypeNonMeasuredPointsValues = [- double(realmax("single")), ...
                                     double(intmin("int8")), ...
                                     double(intmin("int16")), ...
                                     double(intmin("int32")), ...
                                   - realmax("double")];
nonMeasuredPointsValueDictionary = dictionary(dataTypeValue, ...
                                        dataTypeNonMeasuredPointsValues);
nonMeasuredPointsValue = nonMeasuredPointsValueDictionary(dataType);
Z(Z == nonMeasuredPointsValue) = NaN;

% Reshape height map
Z = reshape(Z, h.NumPoints, h.NumProfiles);

% Rotate map to get the correct orientation
Z = rot90(Z);

end

function [Z, h] = read_sdf_ascii(fid, h)
% Read an ASCII sdf file

% Read string from the sdf file
fullString = string(fread(fid, "*char").');

% Split string into sections
stringParts = strsplit(fullString, "*");

% Read header
headerString = stringParts(1);
headerString = splitlines(headerString);
headerString(headerString == "") = [];

% Parse header string
for line = headerString.'
    stringSplit = strsplit(line, "=");
    stringSplit = strtrim(stringSplit);
    if ismember(stringSplit(1), ["ManufacID", "CreateDate", "ModDate"])
        h.(stringSplit(1)) = stringSplit(2);

    else
        h.(stringSplit(1)) = str2double(stringSplit(2));

    end

end

% Format data type for MATLAB
dataTypeValue = [3 4 5 6 7];
dataTypePrecision = ["float32" "int8", "int16", "int32", "double"];
dataTypeDictionary = dictionary(dataTypeValue, dataTypePrecision);
h.DataType = dataTypeDictionary(h.DataType);

% Decode header dates
h.CreateDate = decodeDate(h.CreateDate);
h.ModDate = decodeDate(h.ModDate);

% Read height map
Z = stringParts(2);

% Remove new line characters
Z = replace(Z, newline, " ");

% Remove carriage returns CR -> char(13)
Z = erase(Z, char(13));

% Trim height map string
Z = strtrim(Z);

% Split height map string to isolate height map points
Z = strsplit(Z, " ");

% Convert height map string to number
% Note: this also replaces invalid values ("BAD") with non-measured points
% (NaN)
Z = str2double(Z);

% Reshape height map
Z = reshape(Z, h.NumPoints, h.NumProfiles);

% Rotate map to get the correct orientation
Z = rot90(Z);

% Read trailer data
trailerString = stringParts(3);
if contains(trailerString, "<")
    trailerString = splitlines(trailerString);
    trailerString(trailerString == "") = [];
    trailer = parseTrailer(trailerString);
    
    % Combine header and trailer
    h = combineStructure(h, trailer);

end

end

function str = decodeManufacturerID(str)
% Decode manufacturer ID string

% Remove NULL termination character
str = erase(str, char(0));

% Remove string leading and trailing characters
str = strtrim(str);

end

function dt = decodeDate(timestamp)
% Decode date string into a datetime instance

% Constant values
INVALID_DATE = string(repmat('0', [1 12]));
DATE_INPUT_FORMAT = "ddMMyyyyHHmm";

% Check if data is invalid
if timestamp == INVALID_DATE
    % If true, set to NaT value
    dt = NaT;

else
    % Else, parse date
    dt = datetime(timestamp, InputFormat = DATE_INPUT_FORMAT);

end

end

function h = parseTrailer(str)
% Format trailer XML structure into MATLAB structure

% Create structure
h = struct;

% Keep string before XML closing tag
str = extractBefore(str, "< /");

% Erase first character from XML opening tag
str = erase(str, "<");

% Parse string into MATLAB structure
for line = str.'
    splitStr = strsplit(line, ">");
    splitStr = strtrim(splitStr);

    h.(splitStr(1)) = splitStr(2);

end

end

function s = combineStructure(s, otherS)
% Merge structures

% Get structure fields
fields = string(fieldnames(otherS));

% Copy fields from the second structure into the main structure
for field = fields.'
    s.(field) = otherS.(field);

end

end