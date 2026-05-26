function B = readData(B)
% readData - Read the data linked to an OPDBlock instance
%
% Syntax
%
%     B = B.readData()
%
% Description
%
%     readData reads the data linked to an OPDBlock instance contained
%     in the block structure of Bruker .opd files.
%
% Input arguments
%
%     B       OPDBlock
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     B       OPDBlock
%
% Example 1
%
%     % Create an OPDBlock instance and read the .opd file data linked to
%     % the OPDBlock instance
%     filename = "abrasion.opd";
%     fid = fopen(filename, "rb", "ieee-le");
%     B = OPDBlock(fid)
%     B = B.readHeader();
%     B = B.readData();
%
% See also: OPDBlock, SurfaceIO, read, read_opd
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 26/05/2026

% Preallocate data array and scalar values
data = [];
mapFlag = false;
memorySize = 4;

% Check the name contained in the current OPDBlock
switch B.name
    case {"RAW DATA"; "RAW_DATA"; "Raw"; "SAMPLE_DATA"; "OPD"}
        % Read array size
        nRows = fread(B.fileID, 1, "short");
        nColumns = fread(B.fileID, 1, "short");

        % Check the memory size 
        memorySize = fread(B.fileID, 1, "short");

        % Detect data type depending on data memory size
        switch memorySize
            case 4
                memoryType = "float";

            case 2
                memoryType = "short";

            otherwise
                memoryType = "char";

        end

        % Read array
        data = fread(B.fileID, [nColumns nRows], memoryType);

        % Set the mapFlag to true as the array contained map values
        % i.e., height if the map is a topography
        mapFlag = true;

    case "Wavelength"
        % Read map metadata
        data = fread(B.fileID, 1, "float");

    case "Mult"
        % Read map metadata
        data = fread(B.fileID, 1, "short");

    case "Aspect"
        % Read map metadata
        data = fread(B.fileID, 1, "float");

    case "Pixel_size"
        % Read map metadata
        data = fread(B.fileID, 1, "float");

    % If the OPDBlock instance name is not a main keyword, skip data
    % reading
    otherwise
        % Check the OPDBlock type and then skip data reading
        switch B.type
            case 12 % This type code refers to the "long" type
                fseek(B.fileID, B.length, "cof");

            case 8 % This type code refers to the "double" type
                fseek(B.fileID, B.length, "cof");

            case 7 % This type code refers to the "float" type
                fseek(B.fileID, B.length, "cof");

            case 6 % This type code refers to the "short" type
                fseek(B.fileID, B.length, "cof");

            case 5 % This type code refers to the "string" type
                fseek(B.fileID, B.length, "cof");

            case 3 % This type code refers to an array
                rows = fread(B.fileID, 1, "short");
                columns = fread(B.fileID, 1, "short");
                elementSize = fread(B.fileID, 1, "short");

                fseek(B.fileID, rows .* columns .* elementSize, "cof");

            otherwise
                fseek(B.fileID, B.length, "cof");

        end
end

% Store data into the OPDBlock instance properties
B.memorySize = memorySize;
B.data = data;
B.mapFlag = mapFlag;