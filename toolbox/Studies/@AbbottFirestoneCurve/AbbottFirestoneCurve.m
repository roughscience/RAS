classdef AbbottFirestoneCurve
    
    properties
        binsNumber
        fitSmc
        EquivalenceLineWidth = 40;
        slope
        slope2
        intercept
        intercept2
        yupper
        ylower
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
            
            if isnan(S.Z)
                error("Non measured points detected");
            end

            % S.Z = S.Z .* 1000; % to um

            AFC.binsNumber = binsNumber;
            AFC = AFC.getCurve(S);
        end

        %% Methods
        AFC = getMaterialCurve(AFC, S)
        AFC = getCurve(AFC, S)

    end

end