function MNT = wait(MNT)

arguments
    MNT Mountains
end

% Configure file system watcher
userName = string(getenv("USERNAME"));
watchedPath = "C:\Users\" + userName + "\AppData\Local\Temp\";
fileWatcher = System.IO.FileSystemWatcher(watchedPath);
fileWatcher.Filter = "mountains.log";
fileWatcher.EnableRaisingEvents = true;
fileWatcher.addlistener("Created", @eventhandlerChanged);

% Create a variable to escape the pause loop
unlock = false;

while true
    if unlock
        break;
    end

    pause(1);

end

function eventhandlerChanged(source, arg)
% Nested function

filename = "C:\Users\" ...
           + string(getenv("USERNAME")) ...
           + "\AppData\Local\Temp\";

while isfile(filename)
    pause(1);

end

% Modify shared variable is file no longer exists
unlock = true;

end

end