classdef ImageOutput < IMountainsOutput
% ImageOutput - Create a ImageOutput instance
%
% Syntax
%
%     IO = ImageOutput()
%
% Description
%
%     ImageOutput creates a ImageOutput instance for managing
%     output of studiables as image during the Mountains software batch.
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
%                           {"tif"}
%  
% Output
%
%    IO             ImageOutput
%
% Example 1
%
%     % Configure a Mountains instance and run batch
%     mnt = Mountains(version = "9");
%     mnt = mnt.addStudiable("*.sur");
%     mnt = mnt.addTemplate("process.mnt");
%     mnt = mnt.addOutput(ImageOutput(studiableId = 4));
%     mnt.run();
%
% Example 2
%
%     % Configure a Mountains instance and run batch with method chaining
%     mnt = Mountains(version = "9") ...
%               .addStudiable("*.sur") ...
%               .addTemplate("process.mnt") ...
%               .addOutput(ImageOutput(studiableId = 4));
%     mnt.run();
%
% See also: Mountains, DocumentOutput, StudiableOutput, PDFOutput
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
            {mustBeMember(extension, ...
            ["tif", "jpg", "jpeg", "bmp", "gif", "png"])} = "tif"

    end
    
    methods

        function IO = ImageOutput(options)
            % Create a StudiableOutput instance
            arguments
                options.prefix (1,1) string = ""
                options.suffix (1,1) string = ""
                options.studiableID (1,1) double = 1
                options.extension (1,1) string = "tif"

            end

            IO.prefix = options.prefix;
            IO.suffix = options.suffix;
            IO.studiableID = options.studiableID;
            IO.extension = options.extension;

        end

        %% Writing method
        IO = writeOutput(IO, fid, studiable)

    end

end