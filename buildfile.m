function plan = buildfile
% Run build automation tool

import matlab.buildtool.tasks.CodeIssuesTask
import matlab.buildtool.tasks.TestTask

% Create a plan from task functions
plan = buildplan(localfunctions);

% Add a task to identify code issues
plan("check") = CodeIssuesTask("toolbox");

% Add a task to run tests
plan("test") = TestTask;

% Make the "archive" task the default task in the plan
plan.DefaultTasks = "archive";

% Make the "archive" task dependent on the "check" and "test" tasks
plan("archive").Dependencies = ["check" "test"];
plan("package").Dependencies = ["check" "test"];

end

function archiveTask(~)
% Create ZIP file
filename = fullfile("archive", "source_" + ...
    string(datetime("now", Format="yyyy_MM_dd_HH_mm_ss")));
zip(filename, "*");
end

function packageTask(~)
% Package toolbox in a toolbox installation file
projectFile = "toolboxPackaging.prj";
outputFile = fullfile("release", "RAS");
matlab.addons.toolbox.packageToolbox(projectFile, outputFile)
end