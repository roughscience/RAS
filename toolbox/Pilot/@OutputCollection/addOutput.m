function OC = addOutput(OC, output)
% addOutput - Add an Output class to the list of an OutputCollection
% instance
%
% Syntax
%
%     OC = OC.addoutput(StudiableOutput(studiableId = 4))
%
% Description
%
%     addoutput adds an Output instance to the list from an
%     OutputCollection instance for managing outputs of the Mountains
%     software batch mode.
%
% Input arguments
%
%     OC        OutputCollection
%     output    IMountainsOutput child class instance
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     OC        OutputCollection
%
% Example 1
%
%     % Configure a Mountains instance and add a StudiableOutput instance
%     mnt = Mountains(version = "9");
%     mnt = mnt.addStudiable("*.sur");
%     mnt = mnt.addTemplate("process.mnt");
%     mnt.outputs = mnt.outputs.addOutput( ...
%                       StudiableOutput(studiableId = 4));
%
% Example 2
%
%     % Configure a Mountains instance with method chaining add
%     % a StudiableOutput instance
%     mnt = Mountains(version = "9") ...
%               .addStudiable("*.sur") ...
%               .addTemplate("process.mnt");
%     mnt.outputs = mnt.outputs.addOutput( ...
%                       StudiableOutput(studiableId = 4));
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
    output IMountainsOutput
    
end

% Add Output instance to an existing OutputCollection instance
OC.list{end + 1,1} = output;
