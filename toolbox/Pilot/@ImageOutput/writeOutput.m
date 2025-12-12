function IO = writeOutput(IO, fid, studiable)

arguments
    IO ImageOutput
    fid
    studiable (1,1) string
end

[~, core] = fileparts(studiable);

outputString = ['SAVE_STUDIABLE "', ...
               char(fullfile(IO.path, ...
               IO.prefix ...
               + core ...
               + IO.suffix ...
               + "." + IO.extension)), ...
               '" FRAME:', num2str(IO.StudiableID)];

outputString = string(outputString);
fprintf(fid, "%s\n", outputString);

end