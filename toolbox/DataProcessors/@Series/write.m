function SE = write(SE, filename)
% write - Write data into a Digital Surf .ssur file
%
% Syntax
%
%     SE.write(filename)
%
% Description
%
%     write writes a Series instance into a series file
%
% Input arguments
%
%     SE        Series
%     filename  String
%
% Parameter name/value pairs   {default}
% 
%     None
%
% Output
%
%     SE        Series
%
% Example 1
%
%     % Write a Series instance S into a Digital Surf .ssur file
%     S = Surface(512);
%     S.Z = rand(512);
%     SE = Series(S);
%     filename = "sandblasting.ssur"
%     SE.write(filename);
%
% See also: Series, write_ssur
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/10/2025

arguments
    SE Series
    filename string = "series.ssur"

end

% Write the Series instance into a file
SE = SeriesIO.write(SE, filename);