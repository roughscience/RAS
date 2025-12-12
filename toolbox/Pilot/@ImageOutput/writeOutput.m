function IO = writeOutput(IO, fid, studiable)
% writeOutput - Write output commands in file
%
% Syntax
%
%     IO = IO.writeOutput(fid, studiable)
%
% Description
%
%     writeOutput writes output commands in file for the Mountains
%     software batch.
%
% Input arguments
%
%     IO        ImageOutput instance (ImageOutput)
%     fid       double
%     studiable string
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     IO      ImageOutput instance (ImageOutput)
%
% Example 1
%
%     % Write output
%     fid = fopen("test.txt", "Wt");
%     studiable = "abrasion.sur";
%     IO = ImageOutput(studiableID = 4);
%     IO.writeOutput(fid, studiable);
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
    IO ImageOutput
    fid
    studiable (1,1) string
end

% Get file name without path nor extension
[~, core] = fileparts(studiable);

% Create output char
outputString = ['SAVE_STUDIABLE "', ...
               char(fullfile(IO.path, ...
               IO.prefix ...
               + core ...
               + IO.suffix ...
               + "." + IO.extension)), ...
               '" FRAME:', num2str(IO.studiableID)];

% Convert to string
outputString = string(outputString);

% Write string in file
fprintf(fid, "%s\n", outputString);

end