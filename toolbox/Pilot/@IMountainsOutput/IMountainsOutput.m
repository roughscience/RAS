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
%     None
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