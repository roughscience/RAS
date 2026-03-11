function OC = reset(OC)
% reset - Reset output list from an OutputCollection instance
%
% Syntax
%
%     OC = OC.reset()
%
% Description
%
%     reset resets the output list from an OutputCollection instance for
%     managing outputs of the Mountains software batch mode.
%
% Input arguments
%
%     OC      OutputCollection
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
%     % Configure a Mountains instance and reset output collection
%     mnt = Mountains(version = "9");
%     mnt = mnt.addStudiable("*.sur");
%     mnt = mnt.addTemplate("process.mnt");
%     mnt = mnt.addOutput(StudiableOutput(studiableId = 4));
%     mnt.outputs = mnt.outputs.reset();
%
% Example 2
%
%     % Configure a Mountains instance with method chaining and reset
%     %output collection
%     mnt = Mountains(version = "9") ...
%               .addStudiable("*.sur") ...
%               .addTemplate("process.mnt") ...
%               .addOutput(StudiableOutput(studiableId = 4));
%     mnt.outputs = mnt.outputs.reset();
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

arguments
    OC OutputCollection
    
end

% Empty list property of a FileSystem instance
OC.list = {};