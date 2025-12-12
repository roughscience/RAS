function RO = writeOutput(RO, fid, studiable)
% writeOutput - Write output commands in file
%
% Syntax
%
%     RO = RO.writeOutput(fid, studiable)
%
% Description
%
%     writeOutput writes output commands in file for the Mountains
%     software batch.
%
% Input arguments
%
%     RO        ResultOutput instance (ResultOutput)
%     fid       double
%     studiable string
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     RO      ResultOutput instance (ResultOutput)
%
% Example 1
%
%     % Write output
%     fid = fopen("test.txt", "Wt");
%     studiable = "abrasion.sur";
%     RO = ResultOutput();
%     RO.writeOutput(fid, studiable);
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
    RO ResultOutput
    fid
    studiable (1,1) string
end

% Get file name without path nor extension
[~, core] = fileparts(studiable);

% Create output char
commandChar = getCommandChar(RO.byLine);

% Convert to string
outputString = [commandChar, ...
               char(fullfile(RO.path, ...
               RO.prefix ...
               + core ...
               + RO.suffix ...
               + "." + RO.extension)), ...
               '"'];

% Convert to string
outputString = string(outputString);

% Write string in file
fprintf(fid, "%s\n", outputString);

end

%% Helper function
function commandChar = getCommandChar(byLine)
% Get char depending on byLine mode

if byLine
    commandChar = 'EXPORT_CSV_BY_LINE "';
else
    commandChar = 'EXPORT_RESULTS "';

end

end