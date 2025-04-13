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
%     varargin{1}   Empty, Studiable instance, Series instance or String
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     SE      Series instance (Series)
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
                input = varargin{1};
                if isa(input, "Studiable") || isa(input, "Series")
                    SE.data = {input};

                elseif isa(input, "string")
                    SE.data = cellfun(@(x) Surface(x), input, ...
                        'UniformOutput', false);

                elseif isa(input, "char")
                    input = string(input);
                    SE.data = cellfun(@(x) Surface(x), input, ...
                        'UniformOutput', false);
                end

            end

        end



            % if strcmpi(inputs, 'list')
            %     filelist = readfile('dir.txt');
            %     obj.data = cellfun(@(x) Surface(x), filelist, 'UniformOutput', false);
            % elseif ischar(inputs) && ~strcmpi(inputs, 'list')
            %     filelist = fileList(inputs);
            %     obj.data = cellfun(@(x) Surface(x), filelist, 'UniformOutput', false);
            % end
            % 
            % if iscell(inputs) && ...
            %         (isa(inputs{1}, 'Surface') || ...
            %         isa(inputs{1}, 'Series'))
            %     % bug de forme cell vs array
            %     obj.data = cellfun(@(x) x, inputs, 'UniformOutput', false);
            %     cellsize = size(obj.data);
            %     if cellsize(1) == 1
            %         obj.data = obj.data.';
            %     end
            % 
            % elseif isa(inputs, 'Surface')
            %     obj.data = {inputs};
            % end

        % 
        % function obj = Series(inputs, varargin)
        %     if strcmpi(inputs, 'list')
        %         filelist = readfile('dir.txt');
        %         obj.data = cellfun(@(x) Surface(x), filelist, 'UniformOutput', false);
        %     elseif ischar(inputs) && ~strcmpi(inputs, 'list')
        %         filelist = fileList(inputs);
        %         obj.data = cellfun(@(x) Surface(x), filelist, 'UniformOutput', false);
        %     end
        % 
        %     if iscell(inputs) && ...
        %             (isa(inputs{1}, 'Surface') || ...
        %             isa(inputs{1}, 'Series'))
        %         % bug de forme cell vs array
        %         obj.data = cellfun(@(x) x, inputs, 'UniformOutput', false);
        %         cellsize = size(obj.data);
        %         if cellsize(1) == 1
        %             obj.data = obj.data.';
        %         end
        % 
        %     elseif isa(inputs, 'Surface')
        %         obj.data = {inputs};
        %     end
        % 
        % end

        %% Series processing
        SE = run(SE, func, varargin)
        
        %% Data management
        SE = push(SE, newdata)
        SE = pop(SE)
        
        %% Series plotting
        % h = plot(obj);
        
        %% Series analysis
        results = roughnessparameters(SE)

        %% Data read and write
        % SE = write(SE, varargin)

    end

end