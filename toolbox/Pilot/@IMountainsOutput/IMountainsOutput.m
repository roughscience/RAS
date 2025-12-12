classdef (Abstract) IMountainsOutput
% IMountainsOutput - Abstract class for the Interface IMountainsOutput
%
% Syntax
%
%     None
%
% Description
%
%     IMountainsOutput is an Interface abstract class for managing
%     outputs during the Mountains software batch.
%
% Input arguments
%
%     None
%
% Parameter name/value pairs   {default}
% 
%     prefix string: Prefix to append to output file name
%     suffix string: Suffix to append to output file name
%     studiableID double: Select studiable to export in the template
%     document
%     extension string: File format to export
%  
% Output
%
%     None
%
%
% See also: Mountains, StudiableOutput, ImageOutput, PDFOutput,
% ResultOutput, DocumentOutput
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 10/12/2025

    properties
        path (1,1) string
        prefix (1,1) string
        suffix (1,1) string

    end
    
    %% Method to implement
    methods (Abstract)
        O = writeOutput(O, fid, studiable)

    end

end