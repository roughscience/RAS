function parameters = hybridparameters(S)

arguments
    S Studiable3D
end

% Check if there are non-measured points
if isnan(S.Z)
    % If yes, Sdq, Sdr cannot be computed
    parameters.Sdq = NaN;
    parameters.Sdr = NaN;

else
    % If no, do calculations
    % Compute gradients
    [Gdx, Gdy] = gradient(S.Z, S.dy, S.dx);

    % Compute Sdq
    parameters.Sdq = sqrt(sqrt(mean(Gdx .^ 2 + Gdy .^ 2, ...
                     'all', 'omitnan')));

    % Compute Sdr
    parameters.Sdr = 100 * mean(sqrt(1 + Gdx .^ 2 + Gdy .^ 2) - 1, ...
                           'all', 'omitnan');
    
end