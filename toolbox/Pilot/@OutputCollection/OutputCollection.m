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
%     OC      OutputCollection
%
% Example 1
%
%     % Configure a Mountains instance and run batch
%     mnt = Mountains(version = "9");
%     mnt = mnt.addStudiable("*.sur");
%     mnt = mnt.addTemplate("process.mnt");
%     mnt.outputs = mnt.outputs.addOutput(...
%                       StudiableOutput(studiableID = 4));
%     mnt.run();
%
% Example 2
%
%     % Configure a Mountains instance and run batch with method chaining
%     mnt = Mountains(version = "9") ...
%               .addStudiable("*.sur") ...
%               .addTemplate("process.mnt");
%     mnt.outputs = mnt.outputs.addOutput(...
%                       StudiableOutput(studiableID = 4));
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