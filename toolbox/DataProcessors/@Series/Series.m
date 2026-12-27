classdef Series
% Series - Create Series instance
%
% Syntax
%
%     SE = Series
%     SE = Series(Surface())
%     SE = Series(filenames)
%     SE = Series()
%
% Description
%
%     Series creates a Series instance for the manipulation of multiple
%     maps to facilitate data manipulation and analysis of roughness.
%     Series can either import data from file or variable.
%
% Input arguments
%
%     varargin{1}   Empty, Studiable, Series, FileSystem or String
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     SE      Series
%
% Example 1
%
%     % Create an empty Series
%     SE = Series();
%
% Example 2
%
%     % Create a Series from a Surface instance
%     S = Surface();
%     SE = Series(S);
%
% Example 3
%
%     % Create a Series from a string
%     filename = "Abrasion.sur";
%     SE = Series(filename);
%
% See also: Surface, Profile
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 06/04/2025

    properties
        data cell

    end

    methods
        function SE = Series(varargin)
            if nargin > 0
                % Create a Series instance from a Series or a Studiable
                % instance
                input = varargin{1};
                if isa(input, "Studiable") || isa(input, "Series")
                    SE.data = {input};

                % Create a Series instance from filenames
                elseif isa(input, "string") || isa(input, "char")
                    files = FileSystem(input, fullPath = true).files;
                    SE.data = arrayfun(@(x) AutoStudiableIO.read(x), ...
                        files, "UniformOutput", false);
                
                % Create a Series instance from a FileSystem instance
                elseif isa(input, "FileSystem")
                    SE.data = arrayfun(@(x) AutoStudiableIO.read(x), ...
                        input.files, 'UniformOutput', false);

                end

            end

        end

        %% Series processing
        SE = run(SE, func, varargin)
        SE = map(SE, func, varargin)
        studiables = walk(SE)

        %% Data management
        SE = push(SE, newData)
        SE = pop(SE)
        
        %% Series analysis
        results = fieldParameters(SE, parameters)

        %% Data read and write
        SE = write(SE, filename)
        SE = writeStudiable(SE)

        %% Series information
        nStudiable = getStudiableNumber(SE)
        studiableClasses = getStudiableClass(SE)
        result = isSameStudiableClass(SE)
        studiableSizes = getStudiableSize(SE)
        result = isSameStudiableSize(SE)
        S = getStudiableTemplate(SE)

        %% Data transformation
        T = toTensor(SE)

        %% Metrology
        S = uncertainties(SE)
        
    end

end