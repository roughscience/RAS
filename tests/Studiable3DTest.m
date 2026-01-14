classdef Studiable3DTest < matlab.unittest.TestCase
% Studiable3DTest - Test class for the Studiable3D class
%
% Description
%
%     Collection of tests for the Studiable3D class.
%     Only for testing purposes.
%  
% See also: Studiable3D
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
        %     actSolution = Surface([480, 640]);
        %     actSolution.Z(:) = 1;
        %     expSolution = actSolution;
        %     actSolution = actSolution + 2;
        %     expSolution.Z = expSolution.Z + 2;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % function addInstance(testCase)
        %     % Test add method with another Surface instance
        %     surfaceA = Surface([480, 640]);
        %     surfaceB = surfaceA;
        %     surfaceA.Z(:) = 1;
        %     surfaceB.Z(:) = 2;
        %     actSolution = surfaceA + surfaceB;
        %     expSolution = surfaceA;
        %     expSolution.Z(:) = 3;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % function substractValue(testCase)
        %     % Test minus method with numeric value
        %     actSolution = Surface([480, 640]);
        %     actSolution.Z(:) = 1;
        %     expSolution = actSolution;
        %     actSolution = actSolution - 2;
        %     expSolution.Z = expSolution.Z - 2;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % function substractInstance(testCase)
        %     % Test minus method with another Surface instance
        %     surfaceA = Surface([480, 640]);
        %     surfaceB = surfaceA;
        %     surfaceA.Z(:) = 1;
        %     surfaceB.Z(:) = 2;
        %     actSolution = surfaceA - surfaceB;
        %     expSolution = surfaceA;
        %     expSolution.Z(:) = -1;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % function multiplyValue(testCase)
        %     % Test times method with numeric value
        %     actSolution = Surface([480, 640]);
        %     actSolution.Z(:) = 1;
        %     expSolution = actSolution;
        %     actSolution = actSolution .* 2;
        %     expSolution.Z = expSolution.Z .* 2;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % function multiplyInstance(testCase)
        %     % Test times method with another Surface instance
        %     surfaceA = Surface([480, 640]);
        %     surfaceB = surfaceA;
        %     surfaceA.Z(:) = 1;
        %     surfaceB.Z(:) = 2;
        %     actSolution = surfaceA .* surfaceB;
        %     expSolution = surfaceA;
        %     expSolution.Z(:) = 2;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % function matrixMultiplyValue(testCase)
        %     % Test mtimes method with numeric value
        %     actSolution = Surface([480, 640]);
        %     actSolution.Z(:) = 1;
        %     expSolution = actSolution;
        %     actSolution = actSolution * 2;
        %     expSolution.Z = expSolution.Z * 2;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % function matrixMultiplyInstance(testCase)
        %     % Test mtimes method with another Surface instance
        %     surfaceA = Surface([480, 640]);
        %     surfaceB = surfaceA;
        %     surfaceA.Z(:) = 1;
        %     surfaceB.Z(:) = 2;
        %     actSolution = surfaceA * surfaceB;
        %     expSolution = surfaceA;
        %     expSolution.Z = surfaceA.Z .* surfaceB.Z;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % function divideValue(testCase)
        %     % Test rdivide method with numeric value
        %     actSolution = Surface([480, 640]);
        %     actSolution.Z(:) = 4;
        %     expSolution = actSolution;
        %     actSolution = actSolution ./ 2;
        %     expSolution.Z = expSolution.Z ./ 2;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % function divideInstance(testCase)
        %     % Test rdivide method with another Surface instance
        %     surfaceA = Surface([480, 640]);
        %     surfaceB = surfaceA;
        %     surfaceA.Z(:) = 4;
        %     surfaceB.Z(:) = 2;
        %     actSolution = surfaceA ./ surfaceB;
        %     expSolution = surfaceA;
        %     expSolution.Z(:) = 2;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % function matrixDivideValue(testCase)
        %     % Test mrdivide method with numeric value
        %     actSolution = Surface([480, 640]);
        %     actSolution.Z(:) = 4;
        %     expSolution = actSolution;
        %     actSolution = actSolution / 2;
        %     expSolution.Z = expSolution.Z / 2;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % % function matrixDivideInstance(testCase)
        % %     % Test mrdivide method with with another Surface instance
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
        %     actSolution = Surface([480, 640]);
        %     actSolution.Z(:) = 4;
        %     expSolution = actSolution;
        %     actSolution = - actSolution;
        %     expSolution.Z = - expSolution.Z;
        %     testCase.verifyEqual(actSolution, expSolution);
        % end
        % 
        % function fillStudiable3D(testCase)
        %     % Test fill method
        %     actSolution = Surface([480, 640]);
        %     actSolution.Z(:) = 1;
        %     actSolution.NMPpercent = 0;
        %     expSolution = actSolution;
        %     actSolution.Z(1:2:end, 1:2:end) = NaN;
        %     actSolution.NMPpercent = 100 ...
        %         .* sum(isnan(actSolution.Z), 'all') ...
        %         ./ (actSolution.Ny .* actSolution.Nx);
        %     actSolution = actSolution.fill();
        %     testCase.verifyEqual(actSolution.Z, expSolution.Z);
        % end
        % 
        % function removeformStudiable3D(testCase)
        %     % Test removeform method
        %     actSolution = Surface(10);
        %     x = 1:10;
        %     X = meshgrid(x);
        %     actSolution.Z = 10 .* X - 5;
        %     originalSurface = actSolution;
        %     expSolution.Z = zeros(10);
        %     [actSolution, actSolutionForm, actSolutionCoeff] = ...
        %         actSolution.removeform(1);
        %     testCase.verifyEqual(actSolution.Z, expSolution.Z, ...
        %         "AbsTol", 1E-6);
        %     testCase.verifyEqual(actSolutionForm.Z, ...
        %         originalSurface.Z - actSolution.Z);
        %     testCase.verifyEqual(actSolutionCoeff, [5 10 0], ...
        %         "AbsTol", 1E-6);
        % 
        %     % Test input validation
        %     testCase.verifyError(@() actSolution.removeform(7), ...
        %         "MATLAB:validators:mustBeLessThanOrEqual");
        %     testCase.verifyError(@() actSolution.removeform(-1), ...
        %         "MATLAB:validators:mustBeGreaterThanOrEqual");
        %     testCase.verifyError(@() actSolution.removeform(3.14), ...
        %         "MATLAB:validators:mustBeInteger");
        % end

    end

end
