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
%     version   string Version number of the Mountains software
%  
% Output
%
%     MNT      Mountains instance (Mountains)
%
% Example 1
%
%     % Create a Mountains instance
%     mnt = Mountains(version = "9");
%     mnt.studiables = mnt.studiables.addFiles("*.sur");
%     mnt.templates = mnt.templates.addFiles("process.mnt");
%     mnt.outputs = mnt.outputs.addOutput(StudiableOutput(studiableId =
%     4));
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
            ["7.4", "8.0", "8.1", "8.2", "9", "10", "11"])} = "9"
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

        %% File processing
        MNT = combine(request, options)

    end

end