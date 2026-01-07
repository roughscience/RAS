classdef OutputCollection
% OutputCollection - Create a OutputCollection instance
%
% Syntax
%
%     OC = OutputCollection()
%
% Description
%
%     OutputCollection creates a OutputCollection instance for managing
%     outputs of the Mountains software batch mode.
%
% Input arguments
%
%     None
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     OC      OutputCollection instance (OutputCollection)
%
% Example 1
%
%     % Create a Mountains instance
%     mnt = Mountains(version = "9");
%     mnt.studiables = mnt.studiables.addfiles("*.sur");
%     mnt.templates = mnt.templates.addfiles("process.mnt");
%     mnt.outputs = mnt.outputs.addoutput(StudiableOutput(studiableId =
%     4));
%     mnt.run();
%
% See also: StudiableOutput, ImageOutput, ResultOutput, DocumentOutput,
% PDFOutput
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 10/12/2025

    properties
        list cell 

    end
    
    methods
        function OC = OutputCollection()
            % Create OutputCollection instance
     
        end

        %% Output manipulation
        OC = reset(OC)
        OC = addOutput(OC, output)
        
    end

end