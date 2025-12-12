function exeString = getMountainsExecutable(MNT)

if ~ispc
    error("Operating system not supported by the Mountains software.");

end

result = searchMountainsExecutable();

if isempty(result)
    error("No executable detected for the Mountains software.");

end

result = strsplit(result, newline);
exeString = result(contains(result, MNT.version));

if isempty(exeString)
    error("No Mountains executable matches the provided version number.");

end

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

% Extend search to full "Program Files" path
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