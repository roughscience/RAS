function B = readHeader(B)
% readHeader - Read the header structure of an OPDBlock instance
%
% Syntax
%
%     B = B.readHeader()
%
% Description
%
%     readHeader reads the header structure of an OPDBlock instance
%     contained in the block structure of Bruker .opd files.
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
%     % Create an OPDBlock instance and read the .opd file block header
%     filename = "abrasion.opd";
%     fid = fopen(filename, "rb", "ieee-le");
%     B = OPDBlock(fid)
%     B = B.readHeader();
%
% See also: OPDBlock, SurfaceIO, read, read_opd
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 26/05/2026

arguments
    B (1,1) OPDBlock

end

% Read the binary header of the .opd file and store the header values
% in the OPDBlock instance
name = fread(B.fileID, 16, "char");
B.name = string(deblank(char(name')));
B.type = fread(B.fileID, 1, "short");
B.length = fread(B.fileID, 1, "long");
B.attribute = fread(B.fileID, 1, "ushort");
