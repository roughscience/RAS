classdef StudiableOutput < IMountainsOutput
% StudiableOutput - Create a StudiableOutput instance
%
% Syntax
%
%     SO = StudiableOutput()
%
% Description
%
%     StudiableOutput creates a StudiableOutput instance for managing
%     output of studiables during the Mountains software batch.
%
% Input arguments
%
%     None
%
% Parameter name/value pairs   {default}
% 
%     prefix        string  Prefix to append to output file name
%                           {""}
%     suffix        string  Suffix to append to output file name
%                           {""}
%     studiableID   double  Select studiable to export in the template
%                           document
%                           {1}
%     extension     string  File format to export
%                           {"sur"}
%  
% Output
%
%    SO             StudiableOutput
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
% See also: Mountains, DocumentOutput, ImageOutput, PDFOutput
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 10/12/2025

    properties
        studiableID (1,1) double ...
            {mustBeInteger, mustBeGreaterThanOrEqual(studiableID, 1)} = 1
        extension (1,1) string ...
            {mustBeMember(extension, ["sur", "pro", "ssur", "spro"])} ...
            = "sur"

    end
    
    methods
        function SO = StudiableOutput(options)
            % Create a StudiableOutput instance
            arguments
                options.prefix (1,1) string = ""
                options.suffix (1,1) string = ""
                options.studiableID (1,1) double = 1
                options.extension (1,1) string = "sur"

            end

            SO.prefix = options.prefix;
            SO.suffix = options.suffix;
            SO.studiableID = options.studiableID;
            SO.extension = options.extension;

        end

        %% Writing method
        SO = writeOutput(SO, fid, studiable)

    end

end