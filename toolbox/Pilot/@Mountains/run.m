function MNT = run(MNT, options)
% run - Start the Mountains software batch mode
%
% Syntax
%
%     MNT = MNT.run()
%     MNT = MNT.run(makeLog = false)
%
% Description
%
%     run launches the Mountains software batch mode.
%
% Input arguments
%
%     MNT       Mountains
%
% Parameter name/value pairs   {default}
% 
%     makeLog   logical         If true, create a "mountains.log" file
%                               for batch commands
%  
% Output
%
%     MNT        Mountains
%
% Example 1
%
%     % Configure a Mountains instance and run batch
%     mnt = Mountains(version = "9");
%     mnt = mnt.addStudiable("*.sur");
%     mnt = mnt.addTemplate("process.mnt");
%     mnt = mnt.addOutput(StudiableOutput(studiableID = 4));
%     mnt.run();
%
% Example 2
%
%     % Configure a Mountains instance and run batch with method chaining
%     mnt = Mountains(version = "9") ...
%               .addStudiable("*.sur") ...
%               .addTemplate("process.mnt") ...
%               .addOutput(StudiableOutput(studiableID = 4));
%     mnt.run();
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
    options.makeLog (1,1) logical = true

end

% Check if operating system support the Mountains Software
if ~ispc
    error("Operating system not supported by the Mountains software.");

end

% If true, create a "mountains.log" file
if options.makeLog
    MNT.log();

end

if MNT.nProcesses == 1
    % Run a single process of the Mountains software batch mode
    monoRun(MNT);

else
    % Split files to process and run multiple processes of the Mountains
    % software batch mode
    parallelRun(MNT);

end

end

function monoRun(MNT)
% Start the Mountains software batch mode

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
% Split files to process and run multiple processes of the Mountains
% software batch

% Split the FileSystem instance into multiples FileSystem instances
FSArray = MNT.studiables.splitFiles(MNT.nProcesses);
nSubArray = numel(FSArray);
if nSubArray < MNT.nProcesses
    warning("Unbalanced number of processes compared to " ...
          + "number of studiables. Reducing number of processes to " ...
          + nSubArray);

end

% Create temporary copies of template files
templateFiles = duplicateTemplates(MNT, nSubArray);

% Define clean-up job for temporary template files
cleanupTemporyFilesObj = onCleanup(...
    @() deleteTemporaryTemplates(templateFiles));

% Preallocate a cell for MATLAB batch jobs
jobs = cell(nSubArray,1);

for ii = 1:nSubArray
    % Create a Mountains instance for each process
    mntProcess = MNT;
    mntProcess.studiables = FSArray(ii);
    mntProcess.nProcesses = 1;
    mntProcess.templates.files = templateFiles(:,ii);

    mntProcess.log(Parallel = true);

    % Start the Mountains software batch job for the current process
    runMountains = @() mntProcess.run(makeLog = false);
    jobs{ii} = batch(runMountains, 0);

    % Wait for the Mountains software command reading ends
    MNT.wait();

end

% Define clean-up job for MATLAB batch jobs
cleanupJobObj = onCleanup(@() deleteJobs(jobs));

% Wait for the end of all started processes
for ii = numel(jobs)
    wait(jobs{ii});

end

end

function files = duplicateTemplates(MNT, nSubArray)
% Duplicate template files and add template ID as suffix

% Get number of template files
nTemplates = numel(MNT.templates.files);

% Preallocate cell for storing copied template file names
files = cell(nTemplates, 1);

% Create template ID for suffix
paddingSize = 5;
idString = string(1:nSubArray);
idString = pad(idString, paddingSize, "left", "0");
idString = "~" + idString;

% Create the temporary template files
for ii = 1:nTemplates
    template = MNT.templates.files{ii};
    [path, core, extension] = fileparts(template);
    files{ii} = fullfile(path, core + idString + extension);

    for jj = 1:numel(files{ii})
        templateCopyName = files{ii}(jj);
        copyfile(template, templateCopyName);

    end

end

% Store all copied template file names into a String array
files = vertcat(files{:});

end

function deleteTemporaryTemplates(files)
% Delete copied template files
    
% Flatten file name string array
files = files(:);

% Loop trough file names
for file = files.'

    if isfile(file)
        % If file exists, delete file
        delete(file);

    end

end

end

function deleteJobs(job)
% Delete MATLAB batch jobs

% Loop through MATLAB batch jobs
for kk = 1:numel(job)
    % Delete job
    job{kk}.delete();

end

% Clear job variable
clear job;

end