function RO = writeOutput(RO, fid, studiable)

arguments
    RO ResultOutput
    fid
    studiable (1,1) string
end

[~, core] = fileparts(studiable);

commandChar = getCommandChar(RO.byLine);

outputString = [commandChar, ...
               char(fullfile(RO.path, ...
               RO.prefix ...
               + core ...
               + RO.suffix ...
               + "." + RO.extension)), ...
               '" FRAME:', num2str(RO.studiableID)];

outputString = string(outputString);
fprintf(fid, "%s\n", outputString);

end

%% Helper function
function commandChar = getCommandChar(byLine)

if byLine
    commandChar = 'EXPORT_CSV_BY_LINE "';
else
    commandChar = 'EXPORT_RESULTS "';

end

end