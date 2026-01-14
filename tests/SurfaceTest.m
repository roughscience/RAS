classdef SurfaceTest < matlab.unittest.TestCase
% SurfaceTest - Test class for the Surface class
%
% Description
%
%     Collection of tests for the Surface class.
%     Only for testing purposes.
%  
% See also: Surface
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 29/03/2025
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
            % Create Surface instances for test
            testCase.instanceA = Surface([2 3]);
            testCase.instanceA.Z = [ 1   4  9
                                    -2 1.2  5];

            testCase.instanceB = testCase.instanceA;
            testCase.instanceB.Z = [ 2  3  NaN
                                    -1 4.5   0];

            testCase.instanceC = Surface([3 2]);
            testCase.instanceC.Z = [  1   4 
                                      9  -2
                                    1.2   5];

            testCase.instanceD = Surface([5 4]);
            testCase.instanceD.Z = [  1  NaN   -2  4
                                      5   -3    0 -1
                                      6    4   -5  3
                                     -2    7   -4  1
                                      3    8  NaN -6];

            testCase.numericArray = [1 NaN -2
                                     5  -3  0];

            testCase.numericArrayUncompatibleSize ...
                                  = [ 1  NaN   -2  4
                                      5   -3    0 -1
                                      6    4   -5  3
                                     -2    7   -4  1
                                      3    8  NaN -6];

        end
    end

    methods (TestMethodSetup)
        % Setup for each test
    end

    methods (Test)
        % Test methods

        %% Constructor tests
        function emptySurfaceTest(testCase)
            % Test Surface instance creation with no inputs
            actSolution = Surface();
            expSolution = Surface();
            expSolution.File = "";
            expSolution.Nx = 1;
            expSolution.x0 = 0;
            expSolution.dx = 1;
            expSolution.Xunit = "µm";
            expSolution.Ny = 1;
            expSolution.y0 = 0;
            expSolution.dy = 1;
            expSolution.Yunit = "µm";
            expSolution.dz = 1;
            expSolution.Z = nan;
            expSolution.Zunit = "µm";
            expSolution.NMPpercent = 100;
            testCase.verifyEqual(actSolution, expSolution);

        end

        function oneNumericArgumentSurfaceTest(testCase)
            % Test Surface instance creation with one numeric input
            actSolution = Surface(512);
            expSolution = Surface();
            expSolution.File = "";
            expSolution.Nx = 512;
            expSolution.x0 = 0;
            expSolution.dx = 1;
            expSolution.Xunit = "µm";
            expSolution.Ny = 512;
            expSolution.y0 = 0;
            expSolution.dy = 1;
            expSolution.Yunit = "µm";
            expSolution.dz = 1;
            expSolution.Z = nan(512, 512);
            expSolution.Zunit = "µm";
            expSolution.NMPpercent = 100;
            testCase.verifyEqual(actSolution, expSolution);

        end

        function twoNumericArgumentsSurfaceTest(testCase)
            % Test Surface instance creation with one numeric input
            actSolution = Surface([480, 640]);
            expSolution = Surface();
            expSolution.File = "";
            expSolution.Nx = 640;
            expSolution.x0 = 0;
            expSolution.dx = 1;
            expSolution.Xunit = "µm";
            expSolution.Ny = 480;
            expSolution.y0 = 0;
            expSolution.dy = 1;
            expSolution.Yunit = "µm";
            expSolution.dz = 1;
            expSolution.Z = nan(480, 640);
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
                @() actSolution + testCase.numericArray.', ...
                "MATLAB:sizeDimensionsMustMatch");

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
                "RAS:Studiable3D:sizeDimensionsMustMatch");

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
                "MATLAB:sizeDimensionsMustMatch");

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
                "RAS:Studiable3D:sizeDimensionsMustMatch");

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
                "MATLAB:sizeDimensionsMustMatch");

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
                "RAS:Studiable3D:sizeDimensionsMustMatch");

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

        function matrixMultiplyArrayDifferentCompatibleSize(testCase)
            % Test mtimes method with numeric array with different
            % compatible size
            actSolution = testCase.instanceA;
            expSolution = actSolution;
            actSolution = actSolution * testCase.numericArray.';
            expSolution.Z = expSolution.Z * testCase.numericArray.';
            testCase.verifyEqual(actSolution, expSolution);

        end

        function matrixMultiplyArrayUncompatibleSize(testCase)
            % Test mtimes method with numeric array with different
            % uncompatible size
            A = testCase.instanceA;
            testCase.verifyError(...
                @() A * testCase.numericArrayUncompatibleSize, ...
                "MATLAB:innerdim");

        end

        function matrixMultiplyInstanceSameSize(testCase)
            % Test mtimes method with another Surface instance
            A = testCase.instanceA;
            B = testCase.instanceB;
            testCase.verifyError(...
                @() A * B, ...
                "RAS:Studiable3D:innerdim");

        end

        function matrixMultiplyInstanceDifferentCompatibleSize(testCase)
            % Test mtimes method with another Surface instance
            A = testCase.instanceA;
            B = testCase.instanceC;
            actSolution = A * B;
            expSolution = A;
            expSolution.Z = A.Z * B.Z;
            [expSolution.Ny, expSolution.Nx] = size(expSolution.Z);
            testCase.verifyEqual(actSolution, expSolution);

        end

        function matrixMultiplyInstanceDifferentUncompatibleSize(testCase)
            % Test mtimes method with another Surface instance
            A = testCase.instanceA;
            B = testCase.instanceD;
            testCase.verifyError(...
                @() A * B, ...
                "RAS:Studiable3D:innerdim");
            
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
                "MATLAB:sizeDimensionsMustMatch");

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
                "RAS:Studiable3D:sizeDimensionsMustMatch");

        end

        %% mrdivide method tests
        function matrixRDivideValue(testCase)
            % Test mrdivide method with numeric value
            actSolution = testCase.instanceA;
            expSolution = actSolution;
            actSolution = actSolution * 2;
            expSolution.Z = expSolution.Z * 2;
            [expSolution.Ny, expSolution.Nx] = size(expSolution.Z);
            testCase.verifyEqual(actSolution, expSolution);

        end

        function matrixRDivideArraySameSize(testCase)
            % Test mrdivide method with numeric array with same size
            actSolution = testCase.instanceA;
            expSolution = actSolution;
            actSolution = actSolution / testCase.numericArray;
            expSolution.Z = expSolution.Z / testCase.numericArray;
            testCase.verifyEqual(actSolution, expSolution);

        end

        function matrixRDivideArrayDifferentCompatibleSize(testCase)
            % Test mrdivide method with numeric array with different
            % compatible size
            actSolution = testCase.instanceA;
            expSolution = actSolution;
            actSolution = actSolution / testCase.numericArray.';
            expSolution.Z = expSolution.Z / testCase.numericArray.';
            testCase.verifyEqual(actSolution, expSolution);

            % actSolution = testCase.instanceA;
            % expSolution = actSolution;
            % actSolution = actSolution * testCase.numericArray.';
            % expSolution.Z = expSolution.Z * testCase.numericArray.';
            % testCase.verifyEqual(actSolution, expSolution);

        end

        function matrixRDivideArrayUncompatibleSize(testCase)
            % Test mrdivide method with numeric array with different
            % uncompatible size
            A = testCase.instanceA;
            testCase.verifyError(...
                @() A / testCase.numericArrayUncompatibleSize, ...
                "MATLAB:dimagree");

        end

        function matrixRDivideInstanceSameSize(testCase)
            % Test mrdivide method with another Surface instance
            A = testCase.instanceA;
            B = testCase.instanceB;
            actSolution = A / B;
            expSolution = A;
            expSolution.Z = A.Z / B.Z;
            [expSolution.Ny, expSolution.Nx] = size(expSolution.Z);
            testCase.verifyEqual(actSolution, expSolution);

        end

        function matrixRDivideInstanceDifferentCompatibleSize(testCase)
            % Test mrdivide method with another Surface instance
            A = testCase.instanceA;
            B = testCase.instanceC;
            actSolution = A / B;
            expSolution = A;
            expSolution.Z = A.Z / B.Z;
            % [expSolution.Ny, expSolution.Nx] = size(expSolution.Z);
            testCase.verifyEqual(actSolution, expSolution);

        end

        function matrixRDivideInstanceDifferentUncompatibleSize(testCase)
            % Test mtimes method with another Surface instance
            A = testCase.instanceA;
            B = testCase.instanceD;
            testCase.verifyError(...
                @() A / B, ...
                "RAS:Studiable3D:innerdim");
            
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

        %% fill method test
        function fillInstance(testCase)
            % Test fill method
            actSolution = testCase.instanceA;
            actSolution.Z(:) = 1;
            actSolution.NMPpercent = 0;
            expSolution = actSolution;
            actSolution.Z(1:2:end, 1:2:end) = NaN;
            actSolution.NMPpercent = 100 ...
                .* sum(isnan(actSolution.Z), 'all') ...
                ./ (actSolution.Ny .* actSolution.Nx);
            actSolution = actSolution.fill();
            testCase.verifyEqual(actSolution.Z, expSolution.Z);

        end

        %% removeForm method tests
        function removeFormInstanceValidateOrderNotGreater(testCase)
            % Test removeForm method order argument value is not greater
            % than expected
            actSolution = testCase.instanceA;
            testCase.verifyError(@() actSolution.removeForm(7), ...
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
            actSolution = Surface(10);
            x = 1:10;
            X = meshgrid(x);
            actSolution.Z = 10 .* X - 5;
            originalSurface = actSolution;
            expSolution.Z = zeros(10);
            [actSolution, actSolutionForm, actSolutionCoeff] = ...
                actSolution.removeForm(1);
            testCase.verifyEqual(actSolution.Z, expSolution.Z, ...
                "AbsTol", 1E-6);
            testCase.verifyEqual(actSolutionForm.Z, ...
                originalSurface.Z - actSolution.Z);
            testCase.verifyEqual(actSolutionCoeff, [5 10 0], ...
                "AbsTol", 1E-6);

        end

        function removeFormInstanceDefaultOrder(testCase)
            % Test removeForm method
            actSolution = Surface(10);
            x = 1:10;
            X = meshgrid(x);
            actSolution.Z = 10 .* X - 5;
            originalSurface = actSolution;
            expSolution.Z = zeros(10);
            [actSolution, actSolutionForm, actSolutionCoeff] = ...
                actSolution.removeForm();
            testCase.verifyEqual(actSolution.Z, expSolution.Z, ...
                "AbsTol", 1E-6);
            testCase.verifyEqual(actSolutionForm.Z, ...
                originalSurface.Z - actSolution.Z);
            testCase.verifyEqual(actSolutionCoeff, [5 10 0], ...
                "AbsTol", 1E-6);

        end

        function removeFormInstanceAllOrderPossibleValues(testCase)
            % Test removeForm method
            actSolution = Surface(10);
            x = 1:10;
            X = meshgrid(x);
            actSolution.Z = 10 .* X - 5;
            originalSurface = actSolution;
            expSolution.Z = zeros(10);
            for ii = 0:5
                [actSolution, actSolutionForm, actSolutionCoeff] = ...
                    actSolution.removeForm(ii);
            end
            % testCase.verifyEqual(actSolution.Z, expSolution.Z, ...
            %     "AbsTol", 1E-6);
            % testCase.verifyEqual(actSolutionForm.Z, ...
            %     originalSurface.Z - actSolution.Z);
            % testCase.verifyEqual(actSolutionCoeff, [5 10 0], ...
            %     "AbsTol", 1E-6);

        end

        function removeFormInstanceWithNaN(testCase)
            % Test removeForm method
            actSolution = Surface(10);
            x = 1:10;
            X = meshgrid(x);
            actSolution.Z = 10 .* X - 5;
            actSolution.Z(1,1) = NaN;
            originalSurface = actSolution;
            expSolution.Z = zeros(10);
            [actSolution, actSolutionForm, actSolutionCoeff] = ...
                actSolution.removeForm(1);
            % testCase.verifyEqual(actSolution.Z, expSolution.Z, ...
            %     "AbsTol", 1E-6);
            % testCase.verifyEqual(actSolutionForm.Z, ...
            %     originalSurface.Z - actSolution.Z);
            % testCase.verifyEqual(actSolutionCoeff, [5 10 0], ...
            %     "AbsTol", 1E-6);

        end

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
        %     expSolution.Z = expSolution.Z .* 2;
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
        % function fillSurface(testCase)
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
        % function removeformSurface(testCase)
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
