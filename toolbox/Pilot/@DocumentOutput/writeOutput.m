function DO = writeOutput(DO, fid, studiable)

arguments
    DO DocumentOutput
    fid
    studiable (1,1) string
end

[~, core] = fileparts(studiable);

outputString = ['SAVE_DOCUMENT "', ...
               char(fullfile(DO.path, ...
               DO.prefix ...
               + core ...
               + DO.suffix ...
               + "." + DO.extension)), ...
               '"'];

outputString = string(outputString);
fprintf(fid, "%s\n", outputString);

end