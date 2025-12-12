function MNT = log(MNT)

% Open "mountains.log" file
fid = fopen("mountains.log", "Wt");

for template = MNT.templates.files.'
    outputFolder = getOutputFolder(template, MNT.target);
    prefixString = getPrefixString(template, MNT.prefix);

    for studiable = MNT.studiables.files.'
        writeDocumentStart(fid);
        
        writeLoadStudiable(fid, studiable);
        writeLoadTemplate(fid, template);

        for outputCell = MNT.outputs.list.'
            output = outputCell{1};
            output.path = outputFolder;
            output.prefix = prefixString + output.prefix;
            output.writeOutput(fid, studiable);

        end



    end

end

% Write quit instructions
writeBatchQuit(fid);

% Close "mountains.log" file
fclose(fid);

end

%% Helper functions
function writeDocumentStart(fid)

fprintf(fid, "%s\n", "AUTOSAVE OFF");
fprintf(fid, "%s\n", "NEW_DOCUMENT");
fprintf(fid, "%s\n", "MESSAGES OFF");
fprintf(fid, "%s\n", "STOP_ON_ERROR OFF");
fprintf(fid, "%s\n", "HIDE");

end

function writeLoadStudiable(fid, studiableString)

loadStudiableString = ...
    string(['LOAD_STUDIABLE "', char(studiableString), '"']);
fprintf(fid, "%s\n", loadStudiableString);

end

function writeLoadTemplate(fid, templateString)

loadTemplateString = ...
    string(['APPLY_TEMPLATE "', char(templateString), '"']);
fprintf(fid, "%s\n", loadTemplateString);

end

function writeBatchQuit(fid)

fprintf(fid, "%s\n", "QUIT");

end

function outputFolder = getOutputFolder(template, target)

if strcmpi(target, "current")
    outputFolder = pwd;
elseif strcmpi(target, "template")
    outputFolder = fileparts(template);
end

outputFolder = string(outputFolder);

end

function prefixString = getPrefixString(template, prefix)

if prefix
    [~, prefixString] = fileparts(template);
    prefixString = string(prefixString) + "_";

else
    prefixString = "";

end

end