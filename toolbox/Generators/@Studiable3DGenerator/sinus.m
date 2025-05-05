function S = sinus(SG, amplitude, npeak)

arguments
    SG Studiable3DGenerator
    amplitude (1,1) double
    npeak (:,1) double
end

% Parse number of peaks
nPeakDimension = numel(npeak);
switch nPeakDimension
    case 1
        k = [npeak npeak];
    case 2
        k = [npeak(1) npeak(2)];
    otherwise
                    error("Number of elements in npeak input " ...
                        + "argument must be 1 or 2.")

end

% Prepare peak dimensions for simulation
k = k .* 2;

% Configure generative function
f = @(x,y) amplitude ./ 2 .* sin(k(1) * y).* sin(k(2) * x);

% Configure domain
domain = [0, pi, 0, pi];

% Create Studiable3D instance
S = SG.custom(f, domain);

end