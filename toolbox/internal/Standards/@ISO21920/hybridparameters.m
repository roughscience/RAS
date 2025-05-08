function parameters = hybridparameters(P)

arguments
    P Studiable2D
end

% Check if there are non-measured points
if isnan(P.Z)
    % If yes, Sdq, Sdr cannot be computed
    parameters.Rdq = NaN;
    parameters.Rdr = NaN;

else
    Gdx = gradient(P.Z, P.dx);

    % parameters.Rdq = rms(rad2deg(atan2(Gdx))); % NOK

    parameters.Pdl = sum(sqrt(P.dx .^2 + (P.Z(2:end) - P.Z(1:end-1)).^2)); % OK
    % % If no, do calculations
    % % Compute gradients
    % [Gdx, Gdy] = gradient(S.Z, S.dy, S.dx);
    % 
    % % Compute Sdq
    % parameters.Sdq = sqrt(sqrt(mean(Gdx .^ 2 + Gdy .^ 2, ...
    %                  'all', 'omitnan')));
    % 
    % % Compute Sdr
    % parameters.Rdr = 100 * mean(sqrt(1 + Gdx .^ 2) - 1, ...
    %                        'all', 'omitnan'); % NOK
    % 
end