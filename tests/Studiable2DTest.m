classdef Studiable2DTest < matlab.unittest.TestCase
% Studiable2DTest - Test class for the Studiable2D class
%
% Description
%
%     Collection of tests for the Studiable2D class.
%     Only for testing purposes.
%  
% See also: Profile
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 22/04/2025

    methods (TestClassSetup)
        % Shared setup for the entire test class
    end

    methods (TestMethodSetup)
        % Setup for each test
    end

    methods (Test)
        % Test methods

        % function addValue(testCase)
        %     % Test add method with numeric value
        %     actSolution = Profile(480);
        %     actSolution.Z(:) = 1;
        %     expSolution = actSolution;
        %     actSolution = actSolution + 2;
        %     expSolution.Z = expSolution.Z + 2;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % function addInstance(testCase)
        %     % Test add method with another Studiable2D instance
        %     profileA = Profile(480);
        %     profileB = profileA;
        %     profileA.Z(:) = 1;
        %     profileB.Z(:) = 2;
        %     actSolution = profileA + profileB;
        %     expSolution = profileA;
        %     expSolution.Z(:) = 3;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % function substractValue(testCase)
        %     % Test minus method with numeric value
        %     actSolution = Profile(480);
        %     actSolution.Z(:) = 1;
        %     expSolution = actSolution;
        %     actSolution = actSolution - 2;
        %     expSolution.Z = expSolution.Z - 2;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % function substractInstance(testCase)
        %     % Test minus method with another Studiable2D instance
        %     profileA = Profile(480);
        %     profileB = profileA;
        %     profileA.Z(:) = 1;
        %     profileB.Z(:) = 2;
        %     actSolution = profileA - profileB;
        %     expSolution = profileA;
        %     expSolution.Z(:) = -1;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % function multiplyValue(testCase)
        %     % Test times method with numeric value
        %     actSolution = Profile(480);
        %     actSolution.Z(:) = 1;
        %     expSolution = actSolution;
        %     actSolution = actSolution .* 2;
        %     expSolution.Z = expSolution.Z .* 2;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % function multiplyInstance(testCase)
        %     % Test times method with another Studiable2D instance
        %     profileA = Profile(480);
        %     profileB = profileA;
        %     profileA.Z(:) = 1;
        %     profileB.Z(:) = 2;
        %     actSolution = profileA .* profileB;
        %     expSolution = profileA;
        %     expSolution.Z(:) = 2;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % function matrixMultiplyValue(testCase)
        %     % Test mtimes method with numeric value
        %     actSolution = Profile(480);
        %     actSolution.Z(:) = 1;
        %     expSolution = actSolution;
        %     actSolution = actSolution * 2;
        %     expSolution.Z = expSolution.Z * 2;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % function matrixMultiplyInstance(testCase)
        %     % Test mtimes method with another Studiable2D instance
        %     profileA = Profile(480);
        %     profileB = profileA;
        %     profileA.Z(:) = 1;
        %     profileB.Z(:) = 2;
        %     % profileB.Z = profileB.Z';
        %     actSolution = profileA * profileB;
        %     expSolution = profileA;
        %     expSolution.Z = profileA.Z .* profileB.Z;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % function divideValue(testCase)
        %     % Test rdivide method with numeric value
        %     actSolution = Profile(480);
        %     actSolution.Z(:) = 4;
        %     expSolution = actSolution;
        %     actSolution = actSolution ./ 2;
        %     expSolution.Z = expSolution.Z ./ 2;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % function divideInstance(testCase)
        %     % Test rdivide method with another Studiable2D instance
        %     profileA = Profile(480);
        %     profileB = profileA;
        %     profileA.Z(:) = 4;
        %     profileB.Z(:) = 2;
        %     actSolution = profileA ./ profileB;
        %     expSolution = profileA;
        %     expSolution.Z(:) = 2;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % function matrixDivideValue(testCase)
        %     % Test mrdivide method with numeric value
        %     actSolution = Profile(480);
        %     actSolution.Z(:) = 4;
        %     expSolution = actSolution;
        %     actSolution = actSolution / 2;
        %     expSolution.Z = expSolution.Z / 2;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % % function matrixDivideInstance(testCase)
        % %     % Test mrdivide method with with another Studiable2D instance
        % %     surfaceA = Surface([480, 640]);
        % %     surfaceB = surfaceA;
        % %     surfaceA.Z(:) = 4;
        % %     surfaceB.Z(:) = 2;
        % %     surfaceB.Z = surfaceB.Z';
        % %     actSolution = surfaceA / surfaceB;
        % %     expSolution = surfaceA;
        % %     expSolution.Z = surfaceA.Z / surfaceB.Z;
        % %     testCase.verifyEqual(actSolution, expSolution);
        % % end
        % 
        % function unaryMinus(testCase)
        %     actSolution = Profile(480);
        %     actSolution.Z(:) = 4;
        %     expSolution = actSolution;
        %     actSolution = - actSolution;
        %     expSolution.Z = - expSolution.Z;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end

    end

end
