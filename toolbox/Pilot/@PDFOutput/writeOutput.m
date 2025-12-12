function PO = writeOutput(PO, fid, studiable)
% writeOutput - Write output commands in file
%
% Syntax
%
%     PO = PO.writeOutput(fid, studiable)
%
% Description
%
%     writeOutput writes output commands in file for the Mountains
%     software batch.
%
% Input arguments
%
%     PO        PDFOutput instance (PDFOutput)
%     fid       double
%     studiable string
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     PO      PDFOutput instance (PDFOutput)
%
% Example 1
%
%     % Write output
%     fid = fopen("test.txt", "Wt");
%     studiable = "abrasion.sur";
%     PO = PDFOutput();
%     PO.writeOutput(fid, studiable);
%     fclose(fid);
%
% See also: Mountains, DocumentOutput, ImageOutput, PDFOutput
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 10/12/2025

arguments
    PO PDFOutput
    fid
    studiable (1,1) string
end

% Get file name without path nor extension
[~, core] = fileparts(studiable);

% Create output char
outputString = ['EXPORT_DOCUMENT_AS_PDF "', ...
               char(fullfile(PO.path, ...
               PO.prefix ...
               + core ...
               + PO.suffix ...
               + "." + PO.extension)), ...
               '"'];

% Convert to string
outputString = string(outputString);

% Write string in file
fprintf(fid, "%s\n", outputString);

end