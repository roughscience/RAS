function S = randomPick(S, nPick, length, options)
% randomPick - Randomly pick sub-regions of a Studiable3D instance
%
% Syntax
%
%     S = S.randomPick(nPick, length, options)
%
% Description
%
%     randomPick randomly picks sub-regions from a Studiable3D instance.
%
% Input arguments
%
%     S        Studiable3D
%     nPick    double
%     length   double (1 or 2-element vector)
%     autosave logical
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     S     Studiable3D or Series of Studiable3D if number of picks is
%           higher than 1
%
% Example 1
%
%     % Randomly pick sub-regions
%     S = Surface("Abrasion.sur");
%     S = S.randomPick(50, [150 200]);
%
% Example 2
%
%     % Randomly pick sub-regions and save each pick
%     S = Surface("Abrasion.sur");
%     S.randomPick(50, [150 200], autosave = true);
%
% See also: Studiable3D, Surface
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 15/05/2025

arguments
    S Studiable3D
    nPick double {mustBePositive, mustBeInteger}
    length double {mustBePositive}
    options.autosave logical = false

end

% Check number of element of length array
if isscalar(length)
    % Apply length on X and Y axes
    length = [length length];

elseif numel(length) == 2
    % Do nothing, as length array is already in the correct format

else
    % Raise error
    error("RAS:RandomPick:InvalidLengthArraySize", ...
          "The length input argument must be a 1 or 2-element array.");

end

% Determine number of elements to pick on both axes
pickDim = round(length ./ [S.dy S.dx]);

% Check number of elements to pick on both axes
if pickDim(1) > S.Ny
    % Raise error if number of elements to pick on Y-axis is too big
    error("RAS:RandomPick:DimensionsTooBigOnYAxis", ...
          "Dimensions are too big to extracts surface along Y-axis");

elseif pickDim(2) > S.Nx
    % Raise error if number of elements to pick on X-axis is too big
    error("RAS:RandomPick:DimensionsTooBigOnXAxis", ...
          "Dimensions are too big to extracts surface along X-axis");

elseif pickDim(1) > S.Ny && pickDim(2) > S.Nx
    % Raise error if number of elements to pick on both axes is too big
    error("RAS:RandomPick:DimensionsTooBigOnXYAxes", ...
          "Dimensions are too big to extracts surface along both axes");

end

% Determine maximum position to pick inside the Studiable3D instance
maxPos = [S.Ny S.Nx] - pickDim;

% Copy original Studiable3D instance
Sbase = S;

if nPick > 1 && nargout >= 1
    % If number of pick is higher than one, output is a Series instance
    S = Series();

end

% Loop through random picks
for ii = 1:nPick
    % Determine indexes for rows
    rowBegin = randi(maxPos(1));
    rowEnd = rowBegin + pickDim(1) - 1;

    % Determine indexes for columns
    colBegin = randi(maxPos(2));
    colEnd = colBegin + pickDim(2) - 1;
    
    % Pick randomly from original Studiable3D instance
    Stemp = Sbase.update(Sbase.Z(rowBegin:rowEnd, colBegin:colEnd));

    % Append pick information to the File field
    Stemp.File = Sbase.File + "_" + pad(num2str(ii), 5, "left", "0");

    % Save current random pick if autosave is true
    if options.autosave
        Stemp.write();

    end

    % If an output argument is asked
    if nargout >= 1
        % Add to the Series output instance if number of picks is higher
        % than 1
        if nPick > 1
            S = S.push(Stemp);

        else
            % Else, output is a Studiable3D instance
            S = Stemp;

        end

    end

end
