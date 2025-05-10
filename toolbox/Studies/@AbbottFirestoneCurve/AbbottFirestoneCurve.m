classdef AbbottFirestoneCurve
% AbbottFirestoneCurve - Create an AbbottFirestoneCurve instance
%
% Syntax
%
%     AFC = AbbottFirestoneCurve(S, binsNumber)
%
% Description
%
%     AbbottFirestoneCurve creates a AbbottFirestoneCurve instance of a
%     Studiable3D instance and fits data useful for the computation of
%     functional roughness parameters from the ISO 25 178-2 standard
%
% Input arguments
%
%     S            Studiable3D
%     binsNumber   Number of bins of the histogram
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     AFC      AbbottFirestoneCurve instance (AbbottFirestoneCurve)
%
% Example 1
%
%     % Create an AbbottFirestone instance from a Surface instance
%     S = Surface('Abrasion.sur');
%     AFC = AbbottFirestoneCurve(S);
%
% See also: Studiable3D, Surface
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 11/05/2025
    
    properties
        binsNumber
        equivalenceLineWidth = 40;
        slope
        intercept
        yupper
        ylower
        fitSmc
        fitSmr
        heights
        materialRatio
    end
    
    methods
        function AFC = AbbottFirestoneCurve(S, binsNumber)
            arguments
              S Studiable3D
              binsNumber double = 10000
            end
            
            % Check if non-measured points exist
            if isnan(S.Z)
                % Raise error
                error("Non measured points detected");
            end

            % Set the binsNumber properties
            AFC.binsNumber = binsNumber;

            % Compute AbbottFirestoneCurve and fit data
            AFC = AFC.fitcurve(S);

        end

        %% Methods
        AFC = getmaterialcurve(AFC, S)
        AFC = fitcurve(AFC, S)

    end

end