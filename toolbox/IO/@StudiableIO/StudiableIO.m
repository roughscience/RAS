classdef (Abstract) StudiableIO
    % StudiableIO - Abstract class for inheritance of studiable IO classes
    %
    % Syntax
    %
    %     None
    %
    % Description
    %
    %     Studiable is an abstract class providing a marker to detect
    %     compatible Studiable3D and Studiable2D classes and methods to be
    %     inherited.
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
    % See also: SurfaceIO, ProfileIO, ReflectanceIO
    %
    % References: 
    %
    %     None
    %
    % Author: R. Guibert
    % Date: 15/04/2025

    methods (Static, Abstract)
        [S, h] = read(filename)
        extensions = supportedFormats()

    end

    methods (Static)
        function extensions = supportedFormatsOf(className)
            % Get the list of supported file formats of an IO class
            metaclass = meta.class.fromName(className);
            methods = string({metaclass.MethodList.Name});
            extensions = methods(startsWith(methods, "read_"));
            extensions = sort(extractAfter(extensions, "read_"));

        end

    end

end