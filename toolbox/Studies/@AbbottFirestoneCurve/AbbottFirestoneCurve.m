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
%     functional roughness parameters from the ISO 25 178-2 standard.
%
% Input arguments
%
%     S            Studiable3D
%
% Parameter name/value pairs   {default}
% 
%     binsNumber   double       Number of bins of the histogram
%                               {10000}
%  
% Output
%
%     AFC           AbbottFirestoneCurve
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
        binsNumber double = 10000
        equivalenceLineWidth double = 40;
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
            if any(isnan(S.Z), "all")
                % Raise error if non-measured points exist
                error("RAS:AbbottFirestoneCurve:NonMeasuredPoints", ...
                      "Non measured points detected.");

            end

            % Set the binsNumber properties
            AFC.binsNumber = binsNumber;

            % Compute AbbottFirestoneCurve and fit data
            AFC = AFC.fitCurve(S);

        end

        %% Methods
        AFC = getMaterialCurve(AFC, S)
        AFC = fitCurve(AFC, S)

    end

end