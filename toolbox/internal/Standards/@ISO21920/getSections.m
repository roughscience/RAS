function sections = getSections(P, options)
% getSections - Split the Z-field of a Studiable2D instance into multiple
% sections
%
% Syntax
%
%     sections = getSections(P, options)
%
% Description
%
%     getSections splits the Z-field of a Studiable2D instance into
%     multiple according to ISO 21 920-2 and stores results in a cell.
%
% Input arguments
%
%     P                         Studiable2D
%     evaluationSectionNumber   double (integer), default = 5)
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     sections                  cell of doubles
%
% Example 1
%
%     % Compute roughness height parameters
%     result = ISO21920.getSections(P, evaluationSectionNumber = 5);
%
% See also: ISO21920, Profile, fieldParameters
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 10/05/2025

arguments
    P Profile
    options.evaluationSectionNumber double {mustBeInteger} = 5

end

% Determine section length
sectionLength = floor(P.Nx ./ options.evaluationSectionNumber);

% Preallocate cell
sections = cell(options.evaluationSectionNumber, 1);

if options.evaluationSectionNumber == 1
    % If evaluationSection equals 1, copy Profile Z field into sections
    sections{1} = P.Z;

else
    % If evaluationSection is greater than 1, split profile
    for ii = 1:options.evaluationSectionNumber
        % Determine indexes for array extraction
        rowbegin = 1 + (ii - 1) .* sectionLength;
        rowend = rowbegin + sectionLength - 1;

        % If last index is greater than number of elements, reduce index
        if rowend > P.Nx
            rowend = P.Nx;
            
        end
        
        % Store segmented sections into sections
        sections{ii} = P.Z(rowbegin:rowend);

    end

end