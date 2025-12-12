function SO = writeOutput(SO, fid, studiable)

arguments
    SO StudiableOutput
    fid
    studiable (1,1) string
end

[~, core] = fileparts(studiable);

outputString = ['SAVE_STUDIABLE "', ...
               char(fullfile(SO.path, ...
               SO.prefix ...
               + core ...
               + SO.suffix ...
               + "." + SO.extension)), ...
               '" BANK:', num2str(SO.bankID)];

outputString = string(outputString);
fprintf(fid, "%s\n", outputString);

end