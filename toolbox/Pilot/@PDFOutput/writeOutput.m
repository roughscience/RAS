function PO = writeOutput(PO, fid, studiable)

arguments
    PO PDFOutput
    fid
    studiable (1,1) string
end

[~, core] = fileparts(studiable);

outputString = ['EXPORT_DOCUMENT_AS_PDF "', ...
               char(fullfile(PO.path, ...
               PO.prefix ...
               + core ...
               + PO.suffix ...
               + "." + PO.extension)), ...
               '"'];

outputString = string(outputString);
fprintf(fid, "%s\n", outputString);

end