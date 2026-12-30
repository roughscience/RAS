function SE = write(SE, filename)
% write - Write a Series into a file
%
% Syntax
%
%     SE = SeriesIO.write(SE, filename)
%
% Description
%
%     write writes a Series instance into a series file.
%
% Input arguments
%
%     SE        Series
%     filename  string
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
%     % Write a Series instance SE into a Digital Surf .ssur file
%     S = Surface(512);
%     S.Z = rand(512);
%     SE = Series();
%     SE = SE.push(S);
%     filename = "sandblasting.ssur"
%     Series.write(S, filename);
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
    filename string 
    
end

% Determine file extension
nameSplit = strsplit(filename, '.');
extension = string(lower(nameSplit{end}));

% Select the suitable write method depending on detected file extension
switch extension
    case {"sur"; "ssur"}
        % Write data in a Digital Surf .ssur or .sur file
        SE = SeriesIO.write_ssur(SE, filename);

    otherwise
        % Raise error if export file format is not supported
        error("RAS:FileWriting:UnsupportedFormat", ...
              "File format not supported for writing");

end
