classdef SeriesTest < matlab.unittest.TestCase
    % SeriesTest - Test class for the Series class
    %
    % Description
    %
    %     Collection of tests for the Series class.
    %     Only for testing purposes.
    %
    %
    % See also: Series
    %
    % References:
    %
    %     None
    %
    % Author: R. Guibert
    % Date: 06/04/2025

    methods (TestClassSetup)
        % Shared setup for the entire test class
    end

    methods (TestMethodSetup)
        % Setup for each test
    end

    methods (Test)
        % Test methods

        % function emptySeriesTest(testCase)
        %     % Test Series instance creation with no input
        %     actSolution = Series();
        %     testCase.verifyEmpty(actSolution.data);
        % end
        % 
        % function surfaceSeriesTest(testCase)
        %     % Test Series instance creation with one Surface instance as
        %     % input
        %     S = Surface();
        %     actSolution = Series(S);
        %     testCase.verifyEqual(numel(actSolution.data), 1);
        %     testCase.verifyClass(actSolution.data{1}, 'Surface');
        % end
        % 
        % function seriesSeriesTest(testCase)
        %     % Test Series instance creation with one Series instance as
        %     % input
        %     S = Surface();
        %     SE = Series(S);
        %     actSolution = Series(SE);
        %     testCase.verifyEqual(numel(actSolution.data), 1);
        %     testCase.verifyClass(actSolution.data{1}, 'Series');
        %     testCase.verifyClass(actSolution.data{1}.data{1}, 'Surface');
        % end
        % 
        % function pushTest(testCase)
        %     % Test push method
        %     S = Surface();
        %     SE = Series();
        %     actSolution = SE.push(S);
        %     testCase.verifyEqual(numel(actSolution.data), 1);
        %     testCase.verifyClass(actSolution.data{1}, 'Surface');
        % end
        % 
        % function popTest(testCase)
        %     % Test pop method
        %     S = Surface();
        %     SE = Series();
        %     actSolution = SE.push(S);
        %     actSolution = actSolution.pop();
        %     testCase.verifyEmpty(actSolution.data);
        % end

    end

end