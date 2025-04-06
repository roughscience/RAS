classdef Series

    properties
        data cell
    end

    methods
        function SE = Series(varargin)

            % if nargin == 0
            % end

            if nargin > 0
                input = varargin{1};
                if isa(input, "Surface") || isa(input, "Series")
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

        end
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
        obj = run(obj, func, varargin)
        
        %% Data management
        % obj = addData(obj, newdata);
        
        %% Series plotting
        % h = plot(obj);
        
        %% Series analysis
        % results = roughnessparameters(obj)

    end

end