classdef OPDBlock
% OPDBlock - Create an OPDBlock instance
%
% Syntax
%
%     B = OPDBlock(fileID)
%
% Description
%
%     OPDBlock creates a OPDBlock instance for reading the block structure
%     of Bruker .opd files.
%
% Input arguments
%
%     fileID   double        File identifier of the opened file to read
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     B        OPDBlock
%
% Example 1
%
%     % Create an OPDBlock instance and read the .opd file content
%     filename = "abrasion.opd";
%     fid = fopen(filename, "rb", "ieee-le");
%     B = OPDBlock(fid)
%     B = B.readHeader();
%     B = B.readData();
%
% See also: SurfaceIO, read, read_opd, readHeader, readData
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 26/05/2026

    properties
        fileID (1,1) double
        name (1,1) string
        type (1,1) double
        length (1,1) double
        attribute (1,1) double
        memorySize (1,1) double {mustBeInteger}
        data
        mapFlag (1,1) logical

    end

    methods
        function B = OPDBlock(fileID)
            % Create an OPDBlock instance
            arguments
                fileID (1,1) double

            end

            % Store file ID into the OPDBlock instance
            B.fileID = fileID;

        end

        % Reading functions
        B = readHeader(B)
        B = readData(B)

    end

end