function DO = writeOutput(DO, fid, studiable)
% writeOutput - Write output commands in file
%
% Syntax
%
%     DO = DO.writeOutput(fid, studiable)
%
% Description
%
%     writeOutput writes output commands in file for the Mountains
%     software batch.
%
% Input arguments
%
%     DO        DocumentOutput instance (DocumentOutput)
%     fid       double
%     studiable string
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     DO      DocumentOutput instance (DocumentOutput)
%
% Example 1
%
%     % Write output
%     fid = fopen("test.txt", "Wt");
%     studiable = "abrasion.sur";
%     DO = DocumentOutput();
%     DO.writeOutput(fid, studiable);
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
    DO DocumentOutput
    fid
    studiable (1,1) string
end

% Get file name without path nor extension
[~, core] = fileparts(studiable);

% Create output char
outputString = ['SAVE_DOCUMENT "', ...
               char(fullfile(DO.path, ...
               DO.prefix ...
               + core ...
               + DO.suffix ...
               + "." + DO.extension)), ...
               '"'];

% Convert to string
outputString = string(outputString);

% Write string in file
fprintf(fid, "%s\n", outputString);

end