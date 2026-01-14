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
                "RAS:Surface:sizeDimensionsMustMatch");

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
                "RAS:Surface:sizeDimensionsMustMatch");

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
                "RAS:Surface:sizeDimensionsMustMatch");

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
            % actSolution = A * B;
            % expSolution = A;
            % expSolution.Z = A.Z * B.Z;
            % testCase.verifyEqual(actSolution, expSolution);
            testCase.verifyError(...
                @() A * B, ...
                "RAS:Surface:innerdim");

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
                "RAS:Surface:innerdim");
            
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
