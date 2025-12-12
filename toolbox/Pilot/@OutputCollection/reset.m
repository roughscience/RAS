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
%     OC      OutputCollection instance (OutputCollection)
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
%     mnt.studiables = mnt.studiables.addFiles("*.sur");
%     mnt.templates = mnt.templates.addFiles("process.mnt");
%     mnt.outputs = mnt.outputs.addOutput(StudiableOutput(studiableId =
%     4));
%     mnt.outputs = mnt.outputs.reset()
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