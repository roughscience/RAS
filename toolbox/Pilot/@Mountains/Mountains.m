classdef Mountains
% Mountains - Create a Mountains instance
%
% Syntax
%
%     MNT = Mountains()
%     MNT = Mountains(version = "9")
%
% Description
%
%     Mountains creates a Mountains instance for the control of the
%     Mountains software batch mode.
%
% Input arguments
%
%     None
%
% Parameter name/value pairs   {default}
% 
%     version   string      Version number of the Mountains software
%  
% Output
%
%     MNT       Mountains
%
% Example 1
%
%     % Configure a Mountains instance and run batch
%     mnt = Mountains(version = "9");
%     mnt = mnt.addStudiable("*.sur");
%     mnt = mnt.addTemplate("process.mnt");
%     mnt = mnt.addOutput(StudiableOutput(studiableId = 4));
%     mnt.run();
%
% Example 2
%
%     % Configure a Mountains instance and run batch with method chaining
%     mnt = Mountains(version = "9") ...
%               .addStudiable("*.sur") ...
%               .addTemplate("process.mnt") ...
%               .addOutput(StudiableOutput(studiableId = 4));
%     mnt.run();
%
% See also: StudiableOutput, ImageOutput, ResultOutput
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 10/12/2025

    properties
        version (1,1) string {mustBeMember(version, ...
            ["7.4", "8.0", "8.1", "8.2", "9", "10", "11"])} = "11"
        studiables (1,1) FileSystem = FileSystem(fullPath = true)
        templates (1,1) FileSystem = FileSystem(fullPath = true)
        outputs (1,1) OutputCollection
        target (1,1) string ...
            {mustBeMember(target, ["current", "template"])} = "current"
        prefix (1,1) logical = true
        nProcesses (1,1) double ...
            {mustBeInteger, mustBeGreaterThanOrEqual(nProcesses, 1)} = 1

    end
    
    methods
        function MNT = Mountains(options)
            % Create a Mountains instance
            arguments
                options.Version = "11"

            end

            MNT.version = options.Version;

        end

        %% Batch setup
        MNT = log(MNT, options)
        MNT = run(MNT, options)
        MNT = wait(MNT)
        exeString = getMountainsExecutable(MNT)
        MNT = addStudiable(MNT, request)
        MNT = addTemplate(MNT, request)
        MNT = addOutput(MNT, output)

        %% File processing
        MNT = combine(request, options)

    end

end