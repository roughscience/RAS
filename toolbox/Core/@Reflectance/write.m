function R  = write(R, filename)
% write - Write data into a reflectance map file
%
% Syntax
%
%     write(R, filename)
%
% Description
%
%     write writes a Reflectance instance into a reflectance map file.
%
% Input arguments
%
%     R        Reflectance
%     filename string
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     R        Reflectance
%
% Example 1
%
%     % Write a Reflectance instance R into a RAS .rmf file
%     R = Reflectance(512);
%     R.Z = rand(512);
%     filename = "sandblasting.rmf"
%     R.write(filename);
%
% See also: Reflectance, write_rmf
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 05/12/2025

arguments
    R Reflectance
    filename string = R.File + ".rmf";
    
end

% Write Reflectance instance into file
R = ReflectanceIO.write(R, filename);