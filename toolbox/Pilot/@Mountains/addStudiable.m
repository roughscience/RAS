function MNT = addStudiable(MNT, request)
% addStudiable - Add files to the studiables property of a Mountains
% instance
%
% Syntax
%
%     MNT = MNT.addStudiable(request)
%
% Description
%
%     addStudiable adds files to the listing of studiables files to be
%     processed by a Mountains instance.
%
% Input arguments
%
%     MNT       Mountains
%     request   string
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
% See also: Mountains, addTemplate, addOutput
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 10/3/2026

arguments
    MNT Mountains
    request string

end

% Add files to the FileSystem instance listing studiables to process
MNT.studiables = MNT.studiables.addFiles(request);