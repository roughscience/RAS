classdef PDFOutput < IMountainsOutput
% PDFOutput - Create a PDFOutput instance
%
% Syntax
%
%     PO = PDFOutput()
%
% Description
%
%     PDFOutput creates a PDFOutput instance for managing output of PDF 
%     files during the Mountains software batch.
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
%     extension     string  File format to export
%                           {"pdf"}
%  
% Output
%
%     PO            PDFOutput
%
% Example 1
%
%     % Configure a Mountains instance and run batch
%     mnt = Mountains(version = "9");
%     mnt.studiables = mnt.studiables.addFiles("*.sur");
%     mnt.templates = mnt.templates.addFiles("process.mnt");
%     mnt.outputs = mnt.outputs.addOutput(PDFOutput());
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
        extension (1,1) string {mustBeMember(extension, "pdf")} = "pdf"

    end
    
    methods
        function PO = PDFOutput(options)
            % Create a PDFOutput instance
            arguments
                options.prefix (1,1) string = ""
                options.suffix (1,1) string = ""
                options.extension (1,1) string = "pdf"
                
            end

            PO.prefix = options.prefix;
            PO.suffix = options.suffix;
            PO.extension = options.extension;

        end

        %% Writing method
        PO = writeOutput(PO, fid, studiable)

    end

end