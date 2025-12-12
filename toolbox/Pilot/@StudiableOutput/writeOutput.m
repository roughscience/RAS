function SO = writeOutput(SO, fid, studiable)
% writeOutput - Write output commands in file
%
% Syntax
%
%     SO = SO.writeOutput(fid, studiable)
%
% Description
%
%     writeOutput writes output commands in file for the Mountains
%     software batch.
%
% Input arguments
%
%     SO        StudiableOutput instance (StudiableOutput)
%     fid       double
%     studiable string
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     SO      StudiableOutput instance (StudiableOutput)
%
% Example 1
%
%     % Write output
%     fid = fopen("test.txt", "Wt");
%     studiable = "abrasion.sur";
%     SO = StudiableOutput(studiableID = 4);
%     SO.writeOutput(fid, studiable);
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
    SO StudiableOutput
    fid
    studiable (1,1) string
end

% Get file name without path nor extension
[~, core] = fileparts(studiable);

% Create output char
outputString = ['SAVE_STUDIABLE "', ...
               char(fullfile(SO.path, ...
               SO.prefix ...
               + core ...
               + SO.suffix ...
               + "." + SO.extension)), ...
               '" BANK:', num2str(SO.studiableID)];

% Convert to string
outputString = string(outputString);

% Write string in file
fprintf(fid, "%s\n", outputString);

end