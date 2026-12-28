function MNT = wait(MNT)
% wait - Wait for the Mountains software batch to end reading command file
%
% Syntax
%
%     MNT = MNT.wait()
%
% Description
%
%     wait waits for the Mountains software batch to end reading  the
%     batch command file.
%
% Input arguments
%
%     MNT       Mountains
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     MNT       Mountains
%
% Example 1
%
%     % Configure a Mountains instance and run batch, then wait for the
%     % command file reading process to complete
%     mnt = Mountains(version = "9");
%     mnt = mnt.addStudiable("*.sur");
%     mnt = mnt.addTemplate("process.mnt");
%     mnt = mnt.addOutput(StudiableOutput(studiableID = 4));
%     mnt.run();
%     mnt.wait();
%
% Example 2
%
%     % Configure a Mountains instance and run batch with method chaining,
%     % then wait for the command file reading process to complete
%     mnt = Mountains(version = "9") ...
%               .addStudiable("*.sur") ...
%               .addTemplate("process.mnt") ...
%               .addOutput(StudiableOutput(studiableID = 4));
%     mnt.run();
%     mnt.wait();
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
    
end

% Configure a file system watcher
userName = string(getenv("USERNAME"));
watchedPath = "C:\Users\" + userName + "\AppData\Local\Temp\";
fileWatcher = System.IO.FileSystemWatcher(watchedPath);
fileWatcher.Filter = "mountains.log";
fileWatcher.EnableRaisingEvents = true;
fileWatcher.addlistener("Created", @eventhandlerChanged);

% Create a variable to escape the pause loop
unlock = false;

while true
    % Exit loop if watched file no longer exists
    if unlock
        break;

    end

    % Otherwise, wait 1 second
    pause(1);

end

    function eventhandlerChanged(source, arg)
    % Nested function
    
    % Define watched file name
    filename = fullfile("C:\Users\" ...
               + string(getenv("USERNAME")) ...
               + "\AppData\Local\Temp\", ...
                 "mountains.log");
    
    % If the file still exists, wait 1 second
    while isfile(filename)
        pause(1);
    
    end
    
    % Modify shared variable if file no longer exists
    unlock = true;
    
    end

end