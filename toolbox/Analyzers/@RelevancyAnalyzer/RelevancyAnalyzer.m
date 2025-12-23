classdef RelevancyAnalyzer
% Mountains - Create a Mountains instance
%
% Syntax
%
%     RA = RelevancyAnalyzer()
%
% Description
%
%     Mountains creates a Mountains instance for the control of the
%     Mountains software batch mode.
%
% Input arguments
%
%     None
%
% Parameter name/value pairs   {default}
% 
%     version   string Version number of the Mountains software
%  
% Output
%
%     MNT      Mountains instance (Mountains)
%
% Example 1
%
%     % Create a Mountains instance
%     mnt = Mountains(version = "9");
%     mnt.studiables = mnt.studiables.addFiles("*.sur");
%     mnt.templates = mnt.templates.addFiles("process.mnt");
%     mnt.outputs = mnt.outputs.addOutput(StudiableOutput(studiableId =
%     4));
%     mnt.run();
%
% See also: StudiableOutput, ImageOutput, ResultOutput
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 18/12/2025

    properties
        data (:,:) table = [];
        bootstrapTable (:,:) table = [];
        relevancyTable (:,:) table = [];
        bootstrapNumber (1,1) double {mustBeInteger} = 100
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
                options.class (1,1) string = ""
                options.continuousClass (1,1) logical = false
                options.groupingVariables (:,1) string = ""
                options.delimiter (1,1) string = ";"
                options.sortingValue (1,1) string ...
                    {mustBeMember(options.sortingValue, ...
                    ["f", "relevancyIndex"])} = "f"
                options.verbose (1,1) logical = false
            end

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
        RA = computerelevancy(RA, options)
        RA = run(RA, options)

    end

end