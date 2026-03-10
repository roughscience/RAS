function exeString = getMountainsExecutable(MNT)
% getMountainsExecutable - Get path of the Mountains software executable
%
% Syntax
%
%     exeString = MNT.getMountainsExecutable()
%
% Description
%
%     getMountainsExecutable gets the path of the Mountains software 
%     executable according to required the Mountains software version.
%
% Input arguments
%
%     MNT           Mountains
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     exeString     string      Path to the Mountains software executable
%
% Example 1
%
%     % Configure a Mountains instance and run batch
%     mnt = Mountains(version = "9");
%     executablePath = mnt.getMountainsExecutable();
%
% See also: Mountains, StudiableOutput, ImageOutput, ResultOutput
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 10/12/2025

% Check if operating system is supported the Mountains software
if ~ispc
    error("Operating system not supported by the Mountains software.");

end

% Get output from command line program
result = searchMountainsExecutable();

% Split output if necessary
result = strsplit(result, newline);

% Select the executable path according to the required Mountains software
% version
exeString = result(contains(result, MNT.version));

% Check if result is empty
if isempty(exeString)
    error("No Mountains executable matches the provided version number.");

end

% If multiple paths exist, keep the first result
if numel(exeString) > 1
    exeString = exeString(1);

end

end

%% Helper function
function result = searchMountainsExecutable()
% Get the path of the Mountains software executable

% Search common installation path from Digital Surf
commandString = 'where /R "c:\Program Files\Digital Surf" Mountains.exe';
[~, result] = system(commandString);

% Extend search to the full "Program Files" path
if isempty(result)
    commandString = 'where /R "c:\Program Files\" Mountains.exe';
    [~, result] = system(commandString);

end

% Raise error if no executable have been detected in common installation
% paths
if isempty(result)
    error("No executable detected for the Mountains software.");

end

% Convert char to string
result = string(result);

end