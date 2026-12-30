function parameters = heightParameters(P, options)
% heightParameters - Compute height parameters of a Studiable2D instance
%
% Syntax
%
%     parameters = ISO21920.heightParameters(P, options)
%
% Description
%
%     heightParameters computes roughness height parameters according to
%     ISO 21 920-2 and stores results in a structure.
%
% Input arguments
%
%     P                         Studiable2D
%
% Parameter name/value pairs   {default}
% 
%     evaluationSectionNumber   double (integer)
%                               {5}
%  
% Output
%
%     parameters                structure
%
% Example 1
%
%     % Compute roughness height parameters
%     result = ISO21920.heightParameters(P);
%
% See also: ISO21920, Profile, fieldParameters
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 10/05/2025

arguments
    P Studiable2D
    options.evaluationSectionNumber double = 5

end

% Set reference line to zero
P = P - mean(P.Z, "omitnan");

% Compute Rq
parameters.Rq = rms(P.Z, "omitnan");

% Compute Rsk
parameters.Rsk = skewness(P.Z);

% Compute Rku
parameters.Rku = kurtosis(P.Z);

% Compute Rt
parameters.Rt = max(P.Z, [], "omitnan") - min(P.Z, [], "omitnan");

% Compute Rpt, Rp, Rvt, Rv, Rzx and Rz based on section length according to
% the ISO 21920-2 standard
sectionParameters = getSectionParameters(P, ...
                                         options.evaluationSectionNumber);
parameters.Rpt = sectionParameters.Rpt;
parameters.Rp = sectionParameters.Rp;
parameters.Rvt = sectionParameters.Rvt;
parameters.Rv = sectionParameters.Rv;
parameters.Rzx = sectionParameters.Rzx;
parameters.Rz = sectionParameters.Rz;

% Compute Ra
parameters.Ra = mean(abs(P.Z - mean(P.Z, "omitnan")), "omitnan");

end

%% Helper function
function parameters = getSectionParameters(P, evaluationSectionNumber)
% Get ISO 21920-2 parameters Rpt, Rp, Rvt, Rv, Rzx and Rz

% Note: In ISO 21920-2, Rpt, Rp, Rvt, Rv, Rzx and Rz are based on two
% important implementations: motif segmentation and section length

% Perform motif segmentation
% A motif is defined between two points crossing the reference line, i.e.,
% zero. If heights between those points are positive, this is defined as a
% peak. If heights between those points are negative, this is defined as a
% valley. On the edge parts of the profile, as only one point crosses the
% reference line, these parts are not a motif and should be not considered
% when looking for motif extrema

% Identify points over the reference line using binary mask
maskPeak = P.Z > 0;
maskValley = P.Z <= 0;

% Look for each continuous block (true) in both masks and define an ID
% (integer from 1 to N) to each peak and valley

% Preallocate ID array for peaks and valleys
peakIDs = zeros(P.Nx, 1);
valleyIDs = peakIDs;

% Initialize ID value for peaks and valleys
% Starting at 0 allows to avoid counting the edge part of the profile as a
% motif
currentPeakID = 0;
currentValleyID = 0;

% Initialize counter for masks and profile indexing
ii = 2;

% Loop through points from 2 to P.Nx
while ii <= P.Nx
    % Each time a peak crosses the reference line, increment peak ID
    if abs(maskPeak(ii) - maskPeak(ii-1)) > 0
        currentPeakID = currentPeakID + 1;

    end

    % If the height in the profile is positive, add ID number to the peak
    % ID array
    if P.Z(ii) > 0
        peakIDs(ii) = currentPeakID;

    end

    % Each time a valley crosses the reference line, increment peak ID
    if abs(maskValley(ii) - maskValley(ii-1)) > 0
        currentValleyID = currentValleyID + 1;

    end

    % If the height in the profile is negative, add ID number to the valley
    % ID array
    if P.Z(ii) <= 0
        valleyIDs(ii) = currentValleyID;

    end

    % Increment counter
    ii = ii + 1;

end

% Remove the last peak from the peak ID array if the last element of the
% peak is the last element of the profile
if peakIDs(end) > 0
    peakIDs(peakIDs == peakIDs(end)) = 0;

end

% Remove the last valley from the valley ID array if the last element of
% the valley is the last element of the profile
if valleyIDs(end) > 0
    valleyIDs(valleyIDs == valleyIDs(end)) = 0;

end

% Preallocate arrays for peak and valley extrema
% In these arrays, only the maximum value inside each peak and valley is
% kept
% Other values are set to 0
peakMaxValue = zeros(size(maskPeak));
valleyMinValue = zeros(size(maskPeak));

% Find all maximum values on each peak
for ii = 1:currentPeakID
    currentPeakIdx = peakIDs == ii;
    Ptemp = zeros(size(P.Z));
    Ptemp(currentPeakIdx) = P.Z(currentPeakIdx);
    [maxPeak, maxPeakIdx] = max(Ptemp, [], "omitnan");
    peakMaxValue(maxPeakIdx) = maxPeak;

end

% Find all minimum values on each valley
for ii = 1:currentValleyID
    currentValleyIdx = valleyIDs == ii;
    Ptemp = zeros(size(P.Z));
    Ptemp(currentValleyIdx) = P.Z(currentValleyIdx);
    [minValley, minValleyIdx] = min(Ptemp, [], "omitnan");
    valleyMinValue(minValleyIdx) = minValley;

end

% Determine the number of points in each section length
sectionLength = floor(P.Nx ./ evaluationSectionNumber);

% Preallocate arrays for maximum value of peak, minimum value of valleys
% and Z amplitude values for each section
sectionPeakMax = zeros(evaluationSectionNumber,1);
sectionValleyMin = sectionPeakMax;
sectionAllZ = sectionPeakMax;

% Loop through section number
for jj = 1:evaluationSectionNumber
    % Determine begin and end indexes for array indexing
    beginIdx = 1 + (jj - 1) .* sectionLength;
    if jj ~= evaluationSectionNumber
        endIdx = beginIdx + sectionLength - 1;

    else
        % Last section contains points up to the last element of the
        % initial arrays
        endIdx = P.Nx;

    end

    % Get the maximum height value inside the current section length
    peakMaxSection = peakMaxValue(beginIdx:endIdx);
    sectionPeakMax(jj) = max(peakMaxSection, [], "omitnan");

    % Get the minimum height value inside the current section length and
    % apply absolute value
    valleyMinSection = valleyMinValue(beginIdx:endIdx);
    sectionValleyMin(jj) = abs(min(valleyMinSection, [], "omitnan"));

    % Get the Z amplitude value in the current section length
    % Note: this value is the sum of maximum height and absolute minimum
    % value only if these values are both different from 0
    % Otherwise, Z amplitude is set to 0
    if sectionPeakMax(jj) ~= 0 && sectionValleyMin(jj) ~= 0
        sectionAllZ(jj) = sectionPeakMax(jj) + sectionValleyMin(jj);

    end

end

% Compute parameters
parameters.Rpt = max(sectionPeakMax, [], "omitnan");
parameters.Rp = mean(sectionPeakMax, "omitnan");
parameters.Rvt = max(sectionValleyMin, [], "omitnan");
parameters.Rv = mean(sectionValleyMin, "omitnan");
parameters.Rzx = max(sectionAllZ, [], "omitnan");
parameters.Rz =  mean(sectionAllZ, "omitnan");

end
