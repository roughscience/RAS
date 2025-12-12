function MNT = run(MNT, options)

arguments
    MNT Mountains
    options.makeLog (1,1) logical = true

end

% Check if operating system support the Mountains Software
if ~ispc
    error("Operating system not supported by the Mountains software.");

end

if options.makeLog
    MNT.log();

end

if MNT.nProcesses == 1
    monoRun(MNT);

else
    parallelRun(MNT);

end

end

function monoRun(MNT)

% Get the executable path for the Mountains Software
executablePath = MNT.getMountainsExecutable();

% Define command for mountains.log file copy to relevant folder
copyCommand = string(['copy mountains.log ', ...
    '"c:\Users\%username%\AppData\Local\Temp\mountains.log"']);

% Define command for the Mountains software launch
exeCommand = string(['"', char(executablePath), '" /NOSPLASHCREEN']);

% Combine commands
command = copyCommand + " & " + exeCommand;

% Run command
[~, ~] = system(command);

end

function parallelRun(MNT)

FSArray = MNT.studiables.splitFiles(MNT.nProcesses);
nSubArray = numel(FSArray);
if nSubArray < MNT.nProcesses
    warning("Unbalanced number of processes compared to " ...
          + "number of studiables. Reducing number of processes to " ...
          + nSubArray);

end

% Create temporary copies of .mnt files
templateFiles = duplicateTemplates(MNT, nSubArray);

cleanupTemporyFilesObj = onCleanup(@() deleteTemporaryTemplates(templateFiles));

jobs = cell(nSubArray,1);

for ii = 1:nSubArray
    mntProcess = MNT;
    mntProcess.studiables = FSArray(ii);
    mntProcess.nProcesses = 1;
    mntProcess.templates.files = templateFiles(:,ii);

    mntProcess.log(parallel = true);
    runMountains = @() mntProcess.run(makeLog = false);
    jobs{ii} = batch(runMountains, 0);

    MNT.wait();

end

cleanupJobObj = onCleanup(@() deleteJobs(jobs));

for ii = numel(jobs)
    wait(jobs{ii});

end

end

function files = duplicateTemplates(MNT, nSubArray)

nTemplates = numel(MNT.templates.files);
files = cell(nTemplates,1);

paddingSize = 5;
idString = string(1:nSubArray);
idString = pad(idString, paddingSize, "left", "0");
idString = "~" + idString;

for ii = 1:nTemplates
    template = MNT.templates.files{ii};
    [path, core, extension] = fileparts(template);
    files{ii} = fullfile(path, core + idString + extension);

    for jj = 1:numel(files{ii})
        templateCopyName = files{ii}(jj);
        copyfile(template, templateCopyName);
    end

end

files = vertcat(files{:});

end

function deleteTemporaryTemplates(files)
    
    files = files(:);

    for file = files.'

        if isfile(file)
            delete(file);
        end

    end

end

function deleteJobs(job)

for kk = 1:numel(job)
    job{kk}.delete();

end

clear job;

end