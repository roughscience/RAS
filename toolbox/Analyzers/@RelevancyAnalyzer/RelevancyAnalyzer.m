classdef RelevancyAnalyzer
% RelevancyAnalyzer - Create a RelevancyAnalyzer instance
%
% Syntax
%
%     RA = RelevancyAnalyzer()
%
% Description
%
%     RelevancyAnalyzer creates a RelevancyAnalyzer instance for the
%     determination of parameter relevancy regarding a given class.
%
% Input arguments
%
%     None
%
% Parameter name/value pairs   {default}
% 
%     data               table   Table containing parameter to test for
%                                relevancy
%     bootstrapNumber    double  Number of boostrap values to simulate per
%                                groups {100}
%     bootstrapEstimator string  Operator used by the bootstrap procedure.
%                                Can be "mean" or "std" {"mean"}
%     class              string  Class for which parameter relevancy is
%                                tested
%     continuousClass    logical Boolean to specify if class values are
%                                continuous. If true, ANCOVA is used. Else,
%                                ANOVA is used {false}
%     groupingVariables  string  Variables in the data table used for
%                                group selection
%     delimiter          string  Specify which delimiter is used for
%                                tabular data export {";"}
%     sortingValue       string  Value used for parameter ranking ("f" or
%                                "relevancyIndex") {"f"}
%     verbose            logical If true, methods give additional
%                                information during process {false}
%
% Output
%
%     RA      RelevancyAnalyzer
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
% See also: bootstrap, computeRelevancy, run
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 23/12/2025

    properties
        data (:,:) table = [];
        bootstrapTable (:,:) table = [];
        relevancyTable (:,:) table = [];
        bootstrapNumber (1,1) double {mustBeInteger} = 100
        bootstrapEstimator (1,1) string ...
            {mustBeMember(bootstrapEstimator, ["mean", "std"])} ...
            = "mean"
        class (1,1) string
        continuousClass (1,1) logical = false
        groupingVariables (:,1) string
        bootstrappedFile (1,1) string = ...
            fullfile(pwd, "bootstrap.csv")
        outputFile (1,1) string = ...
            fullfile(pwd, "relevancy.csv")
        delimiter (1,1) string = ";"
        fBoundary (1,2) double = [0 1e300]
        sortingValue (1,1) string ...
            {mustBeMember(sortingValue, ["f", "relevancyIndex"])} = "f"
        verbose (1,1) logical = false
    end

    methods
        function RA = RelevancyAnalyzer(options)
            arguments
                options.data (:,:) table = []
                options.bootstrapNumber (1,1) double = 100
                options.bootstrapEstimator (1,1) string ...
                    {mustBeMember(options.bootstrapEstimator, ...
                    ["mean", "std"])} ...
                    = "mean"
                options.class (1,1) string = ""
                options.continuousClass (1,1) logical = false
                options.groupingVariables (:,1) string = ""
                options.delimiter (1,1) string = ";"
                options.sortingValue (1,1) string ...
                    {mustBeMember(options.sortingValue, ...
                    ["f", "relevancyIndex"])} = "f"
                options.verbose (1,1) logical = false
            end

            % Fill RelevancyAnalyzer properties with optional input
            % arguments
            RA.data = options.data;
            RA.bootstrapNumber = options.bootstrapNumber;
            RA.class = options.class;
            RA.continuousClass = options.continuousClass;
            RA.groupingVariables = options.groupingVariables;
            RA.delimiter = options.delimiter;
            RA.sortingValue = options.sortingValue;
            RA.verbose = options.verbose;

        end

        %% Process methods
        RA = bootstrap(RA)
        RA = computeRelevancy(RA, options)
        RA = run(RA, options)

    end

end