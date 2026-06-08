classdef ProfileTest < matlab.unittest.TestCase
% ProfileTest - Test class for the Profile class
%
% Description
%
%     Collection of tests for the Profile class.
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
    properties
        instanceA
        instanceB
        instanceC
        instanceD
        numericArray
        numericArrayUncompatibleSize

    end

    methods (TestClassSetup)
        % Shared setup for the entire test class

        function testCase = createTestIntance(testCase)
            % Create Profile instances for test
            testCase.instanceA = Profile(3);
            testCase.instanceA = ...
                 testCase.instanceA.update([1 4 9]);

            testCase.instanceB = testCase.instanceA;
            testCase.instanceB = ...
                 testCase.instanceB.update([ 2  3  NaN]);

            testCase.instanceC = Profile(3);
            testCase.instanceC = ...
                 testCase.instanceC.update([1  4]);

            % testCase.instanceD = Surface([5 4]);
            % testCase.instanceD = ...
            %      testCase.instanceD.update([  1  NaN   -2  4
            %                                   5   -3    0 -1
            %                                   6    4   -5  3
            %                                  -2    7   -4  1
            %                                   3    8  NaN -6]);

            testCase.numericArray = [1; NaN; -2];

            testCase.numericArrayUncompatibleSize = [1 NaN -2 4];

        end
    end

    methods (TestMethodSetup)
        % Setup for each test
    end

    methods (Test)
        % Test methods

        function emptyProfileTest(testCase)
            % Test Profile instance creation with no inputs
            actSolution = Profile();
            expSolution = Profile();
            expSolution.File = "";
            expSolution.Nx = 1;
            expSolution.x0 = 0;
            expSolution.dx = 1;
            expSolution.Xunit = "µm";
            expSolution.dz = 1E-6;
            expSolution.Z = nan;
            expSolution.Zunit = "µm";
            expSolution.NMPpercent = 100;
            testCase.verifyEqual(actSolution, expSolution);

        end

        function oneNumericArgumentProfileTest(testCase)
            % Test Profile instance creation with one numeric input
            actSolution = Profile(512);
            expSolution = Profile();
            expSolution.File = "";
            expSolution.Nx = 512;
            expSolution.x0 = 0;
            expSolution.dx = 1;
            expSolution.Xunit = "µm";
            expSolution.dz = 1E-6;
            expSolution.Z = nan(512, 1);
            expSolution.Zunit = "µm";
            expSolution.NMPpercent = 100;
            testCase.verifyEqual(actSolution, expSolution);

        end

        %% plus method tests
        function addValue(testCase)
            % Test plus method with numeric value
            actSolution = testCase.instanceA;
            expSolution = actSolution;
            actSolution = actSolution + 2;
            expSolution.Z = expSolution.Z + 2;
            testCase.verifyEqual(actSolution, expSolution);

        end

        function addArraySameSize(testCase)
            % Test plus method with numeric array with same size
            actSolution = testCase.instanceA;
            expSolution = actSolution;
            actSolution = actSolution + testCase.numericArray;
            expSolution.Z = expSolution.Z + testCase.numericArray;
            testCase.verifyEqual(actSolution, expSolution);

        end

        function addArrayDifferentSize(testCase)
            % Test plus method with numeric array with different size
            actSolution = testCase.instanceA;
            testCase.verifyError(...
                @() actSolution + ...
                testCase.numericArrayUncompatibleSize, ...
                "MATLAB:validation:IncompatibleSize");

        end

        function addInstanceSameSize(testCase)
            % Test plus method with another Surface instance
            A = testCase.instanceA;
            B = testCase.instanceB;
            actSolution = A + B;
            expSolution = A;
            expSolution.Z = A.Z + B.Z;
            testCase.verifyEqual(actSolution, expSolution);

        end

        function addInstanceDifferentSize(testCase)
            % Test plus method with another Surface instance
            A = testCase.instanceA;
            B = testCase.instanceC;
            testCase.verifyError(...
                @() A + B, ...
                "RAS:Studiable2D:sizeDimensionsMustMatch");

        end

        %% minus method tests
        function substractValue(testCase)
            % Test minus method with numeric value
            actSolution = testCase.instanceA;
            expSolution = actSolution;
            actSolution = actSolution - 2;
            expSolution.Z = expSolution.Z - 2;
            testCase.verifyEqual(actSolution, expSolution);

        end

        function substractArraySameSize(testCase)
            % Test minus method with numeric array with same size
            actSolution = testCase.instanceA;
            expSolution = actSolution;
            actSolution = actSolution - testCase.numericArray;
            expSolution.Z = expSolution.Z - testCase.numericArray;
            testCase.verifyEqual(actSolution, expSolution);

        end

        function substractArrayDifferentSize(testCase)
            % Test minus method with numeric array with different size
            actSolution = testCase.instanceA;
            testCase.verifyError(...
                @() actSolution - testCase.numericArray.', ...
                "MATLAB:validation:IncompatibleSize");

        end

        function substractInstanceSameSize(testCase)
            % Test minus method with another Surface instance
            A = testCase.instanceA;
            B = testCase.instanceB;
            actSolution = A - B;
            expSolution = A;
            expSolution.Z = A.Z - B.Z;
            testCase.verifyEqual(actSolution, expSolution);

        end

        function substractInstanceDifferentSize(testCase)
            % Test minus method with another Surface instance
            A = testCase.instanceA;
            B = testCase.instanceC;
            testCase.verifyError(...
                @() A - B, ...
                "RAS:Studiable2D:sizeDimensionsMustMatch");

        end

         %% uminus method tests
        function unaryMinus(testCase)
            % Test uminus method
            actSolution = testCase.instanceA;
            expSolution = actSolution;
            actSolution = - actSolution;
            expSolution.Z = - expSolution.Z;
            testCase.verifyEqual(actSolution, expSolution);

        end

        %% times method tests
        function multiplyValue(testCase)
            % Test times method with numeric value
            actSolution = testCase.instanceA;
            expSolution = actSolution;
            actSolution = actSolution .* 2;
            expSolution.Z = expSolution.Z .* 2;
            testCase.verifyEqual(actSolution, expSolution);

        end

        function multiplyArraySameSize(testCase)
            % Test times method with numeric array with same size
            actSolution = testCase.instanceA;
            expSolution = actSolution;
            actSolution = actSolution .* testCase.numericArray;
            expSolution.Z = expSolution.Z .* testCase.numericArray;
            testCase.verifyEqual(actSolution, expSolution);

        end

        function multiplyArrayDifferentSize(testCase)
            % Test times method with numeric array with different size
            actSolution = testCase.instanceA;
            testCase.verifyError(...
                @() actSolution .* testCase.numericArray.', ...
                "MATLAB:validation:IncompatibleSize");

        end

        function multiplyInstanceSameSize(testCase)
            % Test times method with another Surface instance
            A = testCase.instanceA;
            B = testCase.instanceB;
            actSolution = A .* B;
            expSolution = A;
            expSolution.Z = A.Z .* B.Z;
            testCase.verifyEqual(actSolution, expSolution);

        end

        function multiplyInstanceDifferentSize(testCase)
            % Test times method with another Surface instance
            A = testCase.instanceA;
            B = testCase.instanceC;
            testCase.verifyError(...
                @() A .* B, ...
                "RAS:Studiable2D:sizeDimensionsMustMatch");

        end

        %% mtimes method tests
        function matrixMultiplyValue(testCase)
            % Test mtimes method with numeric value
            actSolution = testCase.instanceA;
            expSolution = actSolution;
            actSolution = actSolution * 2;
            expSolution.Z = expSolution.Z * 2;
            testCase.verifyEqual(actSolution, expSolution);

        end

        function matrixMultiplyArraySameSize(testCase)
            % Test mtimes method with numeric array with same size
            A = testCase.instanceA;
            testCase.verifyError(...
                @() A * testCase.numericArray, ...
                "MATLAB:innerdim");

        end

        function matrixMultiplyArrayDifferentSizeTo2DArray(testCase)
            % Test mtimes method with numeric array with different
            % compatible size but returning a non-allowed 2D array by Z
            % property settings
            A = testCase.instanceA;
            testCase.verifyError(...
                @() A * testCase.numericArray.', ...
                "MATLAB:validation:IncompatibleSize");

        end

        function matrixMultiplyArrayUncompatibleSize(testCase)
            % Test mtimes method with numeric array with different
            % uncompatible size
            A = testCase.instanceA;
            testCase.verifyError(...
                @() A * testCase.numericArrayUncompatibleSize, ...
                "MATLAB:validation:IncompatibleSize");

        end

        function matrixMultiplyInstance(testCase)
            % Test mtimes method with another Surface instance
            A = testCase.instanceA;
            B = testCase.instanceB;
            testCase.verifyError(...
                @() A * B, ...
                "RAS:Studiable2D:notImplemented");

        end

        %% rdivide method tests
        function divideValue(testCase)
            % Test rdivide method with numeric value
            actSolution = testCase.instanceA;
            expSolution = actSolution;
            actSolution = actSolution ./ 2;
            expSolution.Z = expSolution.Z ./ 2;
            testCase.verifyEqual(actSolution, expSolution);

        end

        function divideArraySameSize(testCase)
            % Test rdivide method with numeric array with same size
            actSolution = testCase.instanceA;
            expSolution = actSolution;
            actSolution = actSolution ./ testCase.numericArray;
            expSolution.Z = expSolution.Z ./ testCase.numericArray;
            testCase.verifyEqual(actSolution, expSolution);

        end

        function divideArrayDifferentSize(testCase)
            % Test rdivide method with numeric array with different size
            actSolution = testCase.instanceA;
            testCase.verifyError(...
                @() actSolution ./ testCase.numericArray.', ...
                "MATLAB:validation:IncompatibleSize");

        end

        function divideInstanceSameSize(testCase)
            % Test rdivide method with another Surface instance
            A = testCase.instanceA;
            B = testCase.instanceB;
            actSolution = A ./ B;
            expSolution = A;
            expSolution.Z = A.Z ./ B.Z;
            testCase.verifyEqual(actSolution, expSolution);

        end

        function divideInstanceDifferentSize(testCase)
            % Test rdivide method with another Surface instance
            A = testCase.instanceA;
            B = testCase.instanceC;
            testCase.verifyError(...
                @() A ./ B, ...
                "RAS:Studiable2D:sizeDimensionsMustMatch");

        end

        %% mrdivide method tests
        function matrixRDivideValue(testCase)
            % Test mrdivide method with numeric value
            actSolution = testCase.instanceA;
            expSolution = actSolution;
            actSolution = actSolution / 2;
            expSolution.Z = expSolution.Z / 2;
            [expSolution.Nx,~] = size(expSolution.Z);
            testCase.verifyEqual(actSolution, expSolution);

        end

        function matrixRDivideArraySameSize(testCase)
            % Test mrdivide method with numeric array with same size
            A = testCase.instanceA;
            testCase.verifyError(...
                @() A / testCase.numericArray, ...
                "MATLAB:validation:IncompatibleSize");

        end

        function matrixRDivideArrayUncompatibleSize(testCase)
            % Test mrdivide method with numeric array with different
            % uncompatible size
            A = testCase.instanceA;
            uncompatibleArray = [1 2 3].';
            testCase.verifyError(...
                @() A / uncompatibleArray, ...
                "MATLAB:validation:IncompatibleSize");

        end

        function matrixRDivideInstance(testCase)
            % Test mrdivide method with another Profile instance
            A = testCase.instanceA;
            B = testCase.instanceB;
            testCase.verifyError(...
                @() A / B, ...
                "RAS:Studiable2D:notImplemented");

        end

        %% toTensor method tests
        function convertToTensor(testCase)
            % Test toTensor method
            actSolution = testCase.instanceA;
            expSolution = actSolution.Z;
            actSolution = actSolution.toTensor();
            testCase.verifyEqual(actSolution, expSolution);

        end

        %% update method test
        function updateInstanceWithArray(testCase)
            % Test update method
            actSolution = testCase.instanceA;
            expSolution = testCase.instanceC;
            actSolution = actSolution.update(expSolution.Z);
            testCase.verifyEqual(actSolution, expSolution);

        end
        %% rescale method test
        function rescaleInstance(testCase)
            % Test rescale method
            actSolution = testCase.instanceA;
            expSolution = actSolution;
            lowerBoundary = -2;
            upperBoundary = 3.14;
            actSolution = actSolution.rescale(lowerBoundary, ...
                upperBoundary);
            expSolution.Z = rescale(expSolution.Z, lowerBoundary, ...
                upperBoundary);
            testCase.verifyEqual(actSolution, expSolution);

        end

        function rescaleInstanceWithDefaults(testCase)
            % Test rescale method
            actSolution = testCase.instanceA;
            expSolution = actSolution;
            lowerBoundary = 0;
            upperBoundary = 1;
            actSolution = actSolution.rescale();
            expSolution.Z = rescale(expSolution.Z, lowerBoundary, ...
                upperBoundary);
            testCase.verifyEqual(actSolution, expSolution);

        end

        %% removeForm method tests
        function removeFormInstanceValidateOrderNotGreater(testCase)
            % Test removeForm method order argument value is not greater
            % than expected
            actSolution = testCase.instanceA;
            testCase.verifyError(@() actSolution.removeForm(11), ...
                "MATLAB:validators:mustBeLessThanOrEqual");

        end

        function removeFormInstanceValidateOrderNotLower(testCase)
            % Test removeForm method order argument value is not less
            % than expected
            actSolution = testCase.instanceA;
            testCase.verifyError(@() actSolution.removeForm(-1), ...
                "MATLAB:validators:mustBeGreaterThanOrEqual");

        end

        function removeFormInstanceValidateOrderIsInteger(testCase)
            % Test removeForm method order argument value is integer
            actSolution = testCase.instanceA;
            testCase.verifyError(@() actSolution.removeForm(3.14), ...
                "MATLAB:validators:mustBeInteger");

        end

        function removeFormInstance(testCase)
            % Test removeForm method
            actSolution = Profile(10);
            X = 1:10;
            actSolution.Z = 10 .* X - 5;
            originalProfile = actSolution;
            expSolution.Z = zeros(10,1);
            [actSolution, actSolutionForm, actSolutionCoeff] = ...
                actSolution.removeForm(1);
            testCase.verifyEqual(actSolution.Z, expSolution.Z, ...
                "AbsTol", 1E-6);
            testCase.verifyEqual(actSolutionForm.Z, ...
                originalProfile.Z - actSolution.Z);
            testCase.verifyEqual(actSolutionCoeff, [10 5], ...
                "AbsTol", 1E-6);

        end

        function removeFormInstanceDefaultOrder(testCase)
            % Test removeForm method
            actSolution = Profile(10);
            X = 1:10;
            actSolution.Z = 10 .* X - 5;
            originalSurface = actSolution;
            expSolution.Z = zeros(10,1);
            [actSolution, actSolutionForm, actSolutionCoeff] = ...
                actSolution.removeForm();
            testCase.verifyEqual(actSolution.Z, expSolution.Z, ...
                "AbsTol", 1E-6);
            testCase.verifyEqual(actSolutionForm.Z, ...
                originalSurface.Z - actSolution.Z);
            testCase.verifyEqual(actSolutionCoeff, [10 5], ...
                "AbsTol", 1E-6);

        end

        function removeFormInstanceAllOrderPossibleValues(testCase)
            % Test removeForm method
            actSolution = Profile(10);
            X = 1:10;
            actSolution.Z = 10 .* X - 5;
            for ii = 1:8
                actSolution.removeForm(ii);
            end
            
        end

        function removeFormInstanceWithNaN(testCase)
            % Test removeForm method
            actSolution = Profile(10);
            X = 1:10;
            actSolution.Z = 10 .* X - 5;
            actSolution.Z(1,1) = NaN;
            actSolution.removeForm(1);

        end

    end

end
