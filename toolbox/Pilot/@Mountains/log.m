function MNT = log(MNT, options)
% log - Create a command file for the Mountains software batch mode
%
% Syntax
%
%     MNT = MNT.log()
%
% Description
%
%     log creates the command file ("mountains.log") for the Mountains
%     software batch mode.
%
% Input arguments
%
%     MNT       Mountains
%
% Parameter name/value pairs   {default}
% 
%     Parallel  logical  Option for compatibility for batch with multiple
%                        processes
%                        {false}
%  
% Output
%
%     MNT       Mountains
%
% Example 1
%
%     % Configure a Mountains instance and create command file for
%     % MountainsMap
%     mnt = Mountains(version = "9");
%     mnt = mnt.addStudiable("*.sur");
%     mnt = mnt.addTemplate("process.mnt");
%     mnt = mnt.addOutput(StudiableOutput(studiableID = 4));
%     mnt.log();
%
% Example 2
%
%     % Configure a Mountains instance with method chaining and create
%     % command file for MountainsMap
%     mnt = Mountains(version = "9") ...
%               .addStudiable("*.sur") ...
%               .addTemplate("process.mnt") ...
%               .addOutput(StudiableOutput(studiableID = 4));
%     mnt.log();
%
% See also: Mountains, StudiableOutput, ImageOutput, ResultOutput
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 10/12/2025

arguments
    MNT Mountains
    options.Parallel (1,1) logical = false

end

% Open the "mountains.log" file
mountainsCommandFile = "mountains.log";
fid = fopen(mountainsCommandFile, "Wt");

% Loop through template files
for template = MNT.templates.files.'
    % Define output folder
    outputFolder = getOutputFolder(template, MNT.target);

    % Define prefix string
    prefixString = getPrefixString(template, MNT.prefix, options.Parallel);

    % Loop through studiable files
    for studiable = MNT.studiables.files.'
        % Write commands for Mountains document start
        writeDocumentStart(fid);
        
        % Write command for Mountains studiable loading
        writeLoadStudiable(fid, studiable);

        % Write command for Mountains template loading
        writeLoadTemplate(fid, template);

        % Write commands for required outputs
        for outputCell = MNT.outputs.list.'
            output = outputCell{1};
            output.path = outputFolder;
            output.prefix = prefixString + output.prefix;
            output.writeOutput(fid, studiable);

        end

    end

end

% Write command for Mountains batch exit
writeBatchQuit(fid);

% Close the "mountains.log" file
fclose(fid);

end

%% Helper functions
function writeDocumentStart(fid)
% Write commands for Mountains document start

fprintf(fid, "%s\n", "AUTOSAVE OFF");
fprintf(fid, "%s\n", "NEW_DOCUMENT");
fprintf(fid, "%s\n", "MESSAGES OFF");
fprintf(fid, "%s\n", "STOP_ON_ERROR OFF");
fprintf(fid, "%s\n", "HIDE");

end

function writeLoadStudiable(fid, studiableString)
% Write command for Mountains studiable loading

loadStudiableString = ...
    string(['LOAD_STUDIABLE "', char(studiableString), '"']);
fprintf(fid, "%s\n", loadStudiableString);

end

function writeLoadTemplate(fid, templateString)
% Write command for Mountains template loading

loadTemplateString = ...
    string(['APPLY_TEMPLATE "', char(templateString), '"']);
fprintf(fid, "%s\n", loadTemplateString);

end

function writeBatchQuit(fid)
% Write command for Mountains batch exit

fprintf(fid, "%s\n", "QUIT");

end

function outputFolder = getOutputFolder(template, target)
% Get output folder

if strcmpi(target, "current")
    % Get current working directory
    outputFolder = pwd;

elseif strcmpi(target, "template")
    % Extract path from the template file path
    outputFolder = fileparts(template);

end

% Convert to string
outputFolder = string(outputFolder);

end

function prefixString = getPrefixString(template, prefix, parallel)
% Get prefix string

if prefix
    % Add prefix to studiable file name if required
    [~, prefixString] = fileparts(template);

    if parallel
        % Remove template ID from copied template file names
        prefixString = extractBefore(prefixString, "~");

    end

    % Append the "_" character
    prefixString = string(prefixString) + "_";

else
    % If prefix is false, create an empty string
    prefixString = "";

end

end