function parameters = functionalparameters(AFC, p, q)

arguments
    AFC
    p double = 10 % Value from the ISO 25 178-2 standard
    q double = 80 % Value from the ISO 25 178-2 standard
end

% Check input type for shortcut if a Studiable3D is used
if isa(AFC, "Studiable3D")
    AFC = AbbottFirestoneCurve(AFC);
elseif isa(AFC, "AbbottFirestoneCurve")

else
    % Throw error if input type is not compatible
    error("First input argument should be Studiable3D " ...
        + "or AbbottFirestoneCurve.");
end

% Determine cut level c according to the ISO 25 178-2 standard
c = max(AFC.heights) - 1;

% Compute Sk
parameters.Sk = AFC.yupper - AFC.ylower; % OK

% Compute Smr at cut level c
parameters.Smr = AFC.fitSmr(c); % OK

% Compute Smc at material ratio p
parameters.Smc = AFC.fitSmc(p); % OK

% Compute Sdc between material ratio p = 10 and material ratio q = 90
parameters.Sdc = AFC.fitSmc(10) - AFC.fitSmc(90); % OK

% Compute Smr1
parameters.Smrk1 = AFC.fitSmr(AFC.yupper); % OK

% Compute Smr2
parameters.Smrk2 = AFC.fitSmr(AFC.ylower); % OK

% Compute Spk
% Get the closest height value from yupper
idx = Math.argclosest(AFC.heights, AFC.yupper);
% Compute area
A1 = abs(trapz(AFC.heights(1:idx), AFC.materialRatio(1:idx)));
parameters.Spk = 2 * A1 / parameters.Smrk1; % OK

% Compute Svk
% Get the closest height value from ylower
idx = Math.argclosest(AFC.heights, AFC.ylower);
% Compute area
A2 = abs(trapz(AFC.heights(idx-1:end), ...
    100 - AFC.materialRatio(idx-1:end)));
parameters.Svk = 2 * A2 / (100 - parameters.Smrk2); % OK

% Compute Vmp
idx = Math.argclosest(AFC.heights, AFC.fitSmc(p));
parameters.Vmp = abs(trapz(AFC.heights(1:idx), ....
    AFC.materialRatio(1:idx)) / 100); % OK

% Compute Vmc
idx = Math.argclosest(AFC.heights, AFC.fitSmc(q));
parameters.Vmc = abs(trapz(AFC.heights(1:idx), ...
    AFC.materialRatio(1:idx)) / 100) - parameters.Vmp; % OK

% Compute Vvv
idx = Math.argclosest(AFC.heights, AFC.fitSmc(q));
parameters.Vvv = abs(trapz(AFC.heights(idx:end), ...
    100 - AFC.materialRatio(idx:end)) / 100); % OK

% Compute Vvc
idx = Math.argclosest(AFC.heights, AFC.fitSmc(p));
parameters.Vvc = abs(trapz(AFC.heights(idx:end), ...
    100 - AFC.materialRatio(idx:end)) / 100) - parameters.Vvv; % OK

end