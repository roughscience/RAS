function MNT = addTemplate(MNT, request)
% addTemplate - Add files to the templates property of a Mountains
% instance
%
% Syntax
%
%     MNT = MNT.addTemplate(request)
%
% Description
%
%     addTemplate adds files to the listing of template files to be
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
% See also: Mountains, addStudiable, addOutput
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

% Add files to the FileSystem instance listing templates to process
MNT.templates = MNT.templates.addFiles(request);