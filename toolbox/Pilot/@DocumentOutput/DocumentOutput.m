classdef DocumentOutput < IMountainsOutput
% DocumentOutput - Create a DocumentOutput instance
%
% Syntax
%
%     DO = DocumentOutput()
%
% Description
%
%     DocumentOutput creates a DocumentOutput instance for managing output 
%     of Mountains document files (.mnt) during the Mountains software
%     batch.
%
% Input arguments
%
%     None
%
% Parameter name/value pairs   {default}
% 
%     prefix    string  Prefix to append to output file name
%                       {""}
%     suffix    string  Suffix to append to output file name
%                       {""}
%     extension string  File format to export
%                       {"mnt"}
%  
% Output
%
%     DO      DocumentOutput
%
% Example 1
%
%     % Configure a Mountains instance and run batch
%     mnt = Mountains(version = "9");
%     mnt.studiables = mnt.studiables.addFiles("*.sur");
%     mnt.templates = mnt.templates.addFiles("process.mnt");
%     mnt.outputs = mnt.outputs.addOutput(DocumentOutput());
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

    properties
        extension (1,1) string {mustBeMember(extension, "mnt")} = "mnt"

    end
    
    methods

        function DO = DocumentOutput(options)
            % Create a DocumentOutput instance
            arguments
                options.prefix (1,1) string = ""
                options.suffix (1,1) string = ""
                options.extension (1,1) string = "mnt"
                
            end

            DO.prefix = options.prefix;
            DO.suffix = options.suffix;
            DO.extension = options.extension;

        end

        %% Writing method
        DO = writeOutput(DO, fid, studiable)

    end

end