function S = ackley(SG)

arguments
    SG Studiable3DGenerator
end

% Configure generative function
f = @(x,y) - 20 .* exp(- 0.2 .* sqrt(0.5 * (x.^2 + y.^2))) ...
                - exp(0.5 .* (cos(2 .* pi .* x) + cos(2 .* pi .* y))) ...
                + 20 + exp(1);

% Configure domain
domain = [-pi, pi, -pi, pi];

% Create Studiable3D instance
S = SG.custom(f, domain);

end