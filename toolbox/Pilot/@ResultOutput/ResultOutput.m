classdef ResultOutput < IMountainsOutput
% ResultOutput - Create a ResultOutput instance
%
% Syntax
%
%     RO = ResultOutput()
%
% Description
%
%     ResultOutput creates a ResultOutput instance for managing output of 
%     result data during the Mountains software batch.
%
% Input arguments
%
%     None
%
% Parameter name/value pairs   {default}
% 
%     prefix        string          Prefix to append to output file name
%                                   {""}
%     suffix        string          Suffix to append to output file name
%                                   {""}
%     byLine        logical         Activate result export by line
%                                   {true"}
%     extension     string          File format to export
%                                   {"tif"}
%  
% Output
%
%    RO             ResultOutput
%
% Example 1
%
%     % Configure a Mountains instance and run batch
%     mnt = Mountains(version = "9");
%     mnt = mnt.addStudiable("*.sur");
%     mnt = mnt.addTemplate("process.mnt");
%     mnt = mnt.addOutput(ResultOutput);
%     mnt.run();
%
% Example 2
%
%     % Configure a Mountains instance and run batch with method chaining
%     mnt = Mountains(version = "9") ...
%               .addStudiable("*.sur") ...
%               .addTemplate("process.mnt") ...
%               .addOutput(ResultOutput);
%     mnt.run();
%
% See also: Mountains, StudiableOutput, ImageOutput, PDFOutput
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 10/12/2025

    properties
        byLine (1,1) logical = true
        extension (1,1) string {mustBeMember(extension, "csv")} = "csv"

    end
    
    methods
        function RO = ResultOutput(options)
            % Create a ResultOutput instance
            arguments
                options.prefix (1,1) string = ""
                options.suffix (1,1) string = ""
                options.byLine (1,1) logical = true
                options.extension (1,1) string = "csv"

            end

            RO.prefix = options.prefix;
            RO.suffix = options.suffix;
            RO.byLine = options.byLine;
            RO.extension = options.extension;

        end

        %% Writing method
        RO = writeOutput(RO, fid, studiable)

    end

end