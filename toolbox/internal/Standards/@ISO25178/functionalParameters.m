function parameters = functionalParameters(AFC, p, q)
% functionalParameters - Compute functional parameters of a
% Studiable3D instance
%
% Syntax
%
%     parameters = ISO25178.functionalParameters(AFC, p, q)
%
% Description
%
%     functionalParameters computes roughness functional parameters
%     according to ISO 25 178-2 and stores results in a structure.
%
% Input arguments {default}
%
%     S             Studiable3D or AbbotFirestoneCurve
%     p             double {10}
%     q             double {80}
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     parameters    structure
%
% Example 1
%
%     % Compute roughness functional parameters
%     result = ISO25178.functionalParameters(S);
%
% See also: ISO25178, Surface, fieldParameters
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 10/05/2025

arguments
    AFC
    p (1,1) double = 10 % Value from the ISO 25 178-2 standard
    q (1,1) double = 80 % Value from the ISO 25 178-2 standard

end

% Check input type for shortcut if a Studiable3D is used
if isa(AFC, "Studiable3D")
    % Compute Abbott-Firestone curve
    AFC = AbbottFirestoneCurve(AFC);

elseif isa(AFC, "AbbottFirestoneCurve")
    % If input is a AbbottFirestoneCurve instance, accept input as-is

else
    % Throw error if input type is not compatible
    error("First input argument should be Studiable3D " ...
        + "or AbbottFirestoneCurve.");

end

% Determine cut level c according to the ISO 25 178-2 standard
c = max(AFC.heights) - 1;

% Compute Smr at cut level c
parameters.Smr = AFC.fitSmr(c);

% Compute Smc at material ratio p
parameters.Smc = AFC.fitSmc(p);

% Compute Sdc between material ratio p = 10 and material ratio q = 90
parameters.Sdc = AFC.fitSmc(10) - AFC.fitSmc(90);

% Compute Vmp
idx = Math.argClosest(AFC.heights, AFC.fitSmc(p));
parameters.Vmp = abs(trapz(AFC.heights(1:idx), ....
    AFC.materialRatio(1:idx)) / 100);

% Compute Vmc
idx = Math.argClosest(AFC.heights, AFC.fitSmc(q));
parameters.Vmc = abs(trapz(AFC.heights(1:idx), ...
    AFC.materialRatio(1:idx)) / 100) - parameters.Vmp;

% Compute Vvv
idx = Math.argClosest(AFC.heights, AFC.fitSmc(q));
parameters.Vvv = abs(trapz(AFC.heights(idx:end), ...
    100 - AFC.materialRatio(idx:end)) / 100);

% Compute Vvc
idx = Math.argClosest(AFC.heights, AFC.fitSmc(p));
parameters.Vvc = abs(trapz(AFC.heights(idx:end), ...
    100 - AFC.materialRatio(idx:end)) / 100) - parameters.Vvv;

% Compute Sk
parameters.Sk = AFC.yupper - AFC.ylower;

% Compute Smr1
parameters.Smrk1 = AFC.fitSmr(AFC.yupper);

% Compute Smr2
parameters.Smrk2 = AFC.fitSmr(AFC.ylower);

% Compute Spk
% Get the closest height value from yupper
idx = Math.argClosest(AFC.heights, AFC.yupper);
% Compute area
A1 = abs(trapz(AFC.heights(1:idx), AFC.materialRatio(1:idx)));
parameters.Spk = 2 * A1 / parameters.Smrk1;

% Compute Svk
% Get the closest height value from ylower
idx = Math.argClosest(AFC.heights, AFC.ylower);
% Compute area
A2 = abs(trapz(AFC.heights(idx-1:end), ...
    100 - AFC.materialRatio(idx-1:end)));
parameters.Svk = 2 * A2 / (100 - parameters.Smrk2);
