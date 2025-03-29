classdef SurfaceIO


    methods
        %% Constructor
        function SIO = SurfaceIO

        end

        %% Main functions
        [S, h] = read(SIO, filename)
        % write(SIO, S, filename)

        %% Specific reading functions
        [S, h] = read_sur(SIO, filename)

    end
end