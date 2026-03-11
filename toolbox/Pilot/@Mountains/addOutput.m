function MNT = addOutput(MNT, output)
% addTemplate - Add output to the outputs property of a Mountains
% instance
%
% Syntax
%
%     MNT = MNT.addOutput(output)
%
% Description
%
%     addOutput adds a IMountainsOutput instance to the listing of outputs
%     to be processed exported by the batch commanded by a Mountains
%     instance.
%
% Input arguments
%
%     MNT       Mountains
%     output    IMountainsOutput
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     MNT       Mountains
%
% Example 1
%
%     % Configure a Mountains instance and run batch
%     mnt = Mountains(version = "9");
%     mnt = mnt.addStudiable("*.sur");
%     mnt = mnt.addTemplate("process.mnt");
%     mnt = mnt.addOutput(StudiableOutput(studiableId = 4));
%     mnt.run();
%
% Example 2
%
%     % Configure a Mountains instance and run batch with method chaining
%     mnt = Mountains(version = "9") ...
%               .addStudiable("*.sur") ...
%               .addTemplate("process.mnt") ...
%               .addOutput(StudiableOutput(studiableId = 4));
%     mnt.run();
%
% See also: Mountains, addStudiable, addTemplate
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 10/3/2026

arguments
    MNT Mountains
    output IMountainsOutput

end

% Add an IMountainsOutput instance to the outputs property
MNT.outputs = MNT.outputs.addOutput(output);