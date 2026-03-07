function RA = run(RA, options)
% run - Run the parameter relevancy determination process of a
% RelevancyAnalyzer instance
%
% Syntax
%
%     RA = RA.run()
%
% Description
%
%     run runs the process of the determination of parameter relevancy
%     with a RelevancyAnalyzer instance regarding a given class.
%
% Input arguments
%
%     RA          RelevancyAnalyzer
%
% Parameter name/value pairs   {default}
%         
%     doBootstrap logical Boolean to specify if the bootstrap process
%                         should occur {true}
%
% Output
%
%     RA          RelevancyAnalyzer
%
% Example 1
%
%     % Create a RelevancyAnalyzer instance and find relevant parameters
%     RA = RelevancyAnalyzer();
%     RA.data = data;
%     RA.bootstrapNumber = 1000;
%     RA.class = "brightness";
%     RA.groupingVariables = ["filter"; "scale"];
%     RA = RA.run();
%     relevancy = RA.relevancyTable;
%
% Example 2
%
%     % Create a RelevancyAnalyzer instance and find relevant parameters
%     RA = RelevancyAnalyzer(data = data, ...
%                            bootstrapNumber = 1000, ...
%                            class = "brightness", ...
%                            groupingVariables = ["filter"; "scale"]);
%     RA = RA.run();
%     relevancy = RA.relevancyTable;
%
% Example 3
%
%     % Create a RelevancyAnalyzer instance, perform bootstrap using
%     % standard deviation and find relevant parameters
%     RA = RelevancyAnalyzer(data = data, ...
%                            bootstrapNumber = 1000, ...
%                            bootstrapEstimator = "std", ...
%                            class = "brightness", ...
%                            groupingVariables = ["filter"; "scale"]);
%     RA = RA.run();
%     relevancy = RA.relevancyTable;
%
% See also: RelevancyAnalyzer, bootstrap, computerelevancy
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 23/12/2025

arguments
    RA RelevancyAnalyzer
    options.doBootstrap (1,1) logical = true

end

if options.doBootstrap
    % Perform bootstrap if doBootstrap is true
    RA = RA.bootstrap();

else
    if isempty(RA.bootstrapTable)
        % Raise error if the bootstrapTable property of the
        % RelevancyAnalyzer instance is empty
        error("RAS:RelevancyAnalyzer:emptyBootstrapTable", ...
          "The bootstrapTable property in the RelevancyAnalyzer " + ...
          "instance is empty.");

    end

    if RA.class == ""
        % Raise error if the class property of the
        % RelevancyAnalyzer instance is ""
        error("RAS:RelevancyAnalyzer:emptyClass", ...
          "The class property in the RelevancyAnalyzer " + ...
          "instance is empty.");

    end

    if RA.groupingVariables == ""
        % Raise error if the groupingVariables property of the
        % RelevancyAnalyzer instance is ""
        error("RAS:RelevancyAnalyzer:emptyGroupingVariables", ...
          "The groupingVariables property in the RelevancyAnalyzer " + ...
          "instance is empty.");

    end

end

% Compute relevancy for all parameters regarding a given class and grouping
% variables
RA = computeRelevancy(RA);