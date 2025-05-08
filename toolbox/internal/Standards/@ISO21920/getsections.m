function sections = getsections(P, options)

arguments
    P Profile
    options.evaluationSectionNumber double = 5
end

% Determine section length
sectionLength = round(P.Nx / 5);

% Preallocate cell
sections = cell(options.evaluationSectionNumber, 1);

if options.evaluationSectionNumber == 1
    % If evaluationSection equals 1, copy Profile Z field into sections
    sections{1} = P.Z;

else
    % If evaluationSection is greater than 1, split profile
    for ii = 1:options.evaluationSectionNumber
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