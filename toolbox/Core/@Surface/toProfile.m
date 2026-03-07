function P = toProfile(S, options)
% toProfile - Extract Profile instances from a Surface instance
%
% Syntax
%
%     P = S.toProfile()
%
% Description
%
%     toProfile extracts Profile instances from a Surface instance.
%     If multiple indexes are provided, toProvide returns a Series
%     instance containing the generated Profile instances.
%
% Input arguments
%
%     S       Surface
%
% Parameter name/value pairs   {default}
%
%     dim     Double  Dimension along which profile is extracted {1}
%     index   Double  Indexes of the Z-field of Surface to be extracted. If
%                     index = 0, all indexes along the required dimension
%                     are extracted {0}
%
% Output
%
%     P      Profile or Series (of Profiles)
%
% Example 1
%
%     % Extract a single Profile instance from a Surface instance along 
%     % along Y-axis
%     S = Surface("Abrasion.sur");
%     P = S.toProfile(index = 1);
%
% Example 2
%
%     % Extract first five Profile instances from a Surface instance
%     % along X-axis
%     S = Surface("Abrasion.sur");
%     P = S.toProfile(index = 1:5, dim = 2);
%
% Example 3
%
%     % Extract all Profile instances from a Surface instance along 
%     % along Y-axis
%     S = Surface("Abrasion.sur");
%     P = S.toProfile();
%
% See also: Profile, Surface
%
% References:
%
%     None
%
% Author: R. Guibert
% Date: 15/11/2025

arguments
    S Surface
    options.dim double {mustBeMember(options.dim, [1 2])} = 1
    options.index (1,:) double {mustBePositive, mustBeInteger} = 0

end

% If index input argument is not provided, get default values depending
% on the value of options.dim
if options.index == 0
    options.index = getDefaultIndexes(S, options.dim);

end

% Get number of indexes to extract
nIndex = numel(options.index);

% Create Series if inputs first dimension is higher than 1
if nIndex > 1
    P = Series();
    
end

% When extracting a profile along one axis, metadata are provided by the
% other axis
Ssize = [S.Nx S.Ny];
Sresolution = [S.dx S.dy];
Spos = [S.x0 S.y0];

% Prepapre a template Profile instance
Ptemp = Profile(Ssize(options.dim));
Ptemp.x0 = Spos(options.dim);
Ptemp.dx = Sresolution(options.dim);
Ptemp.Xunit = S.Xunit;
Ptemp.dz = S.dz;
Ptemp.Zunit = S.Zunit;

for ii=options.index
    if options.dim == 1
        % Extract profile along Y-axis
        Ptemp.Z(:) = S.Z(ii,:);

    elseif options.dim == 2
        % Extract profile along X-axis
        Ptemp.Z(:) = S.Z(:,ii);

    end

    % Compute percentage of non-measured points
    Ptemp.NMPpercent = 100 .* sum(isnan(Ptemp.Z), "all") ./ Ptemp.Nx;

    % Add angles to the File field of the Reflectance instance
    nPad = length(num2str(max(Ssize)));
    Ptemp.File = S.File ...
        + "_" + pad(num2str(ii), nPad, "left", "0");

    if nIndex > 1
        % Add Ptemp to Series
        P = P.push(Ptemp);

    end

end

if nIndex == 1
    % Ptemp is now output
    P = Ptemp;

end

end

%% Helper function
function index = getDefaultIndexes(S, dim)
% Get default indexes

if dim == 1
    % Indexes are all rows along Y-axis
    index = 1:S.Ny;

elseif dim == 2
    % Indexes are all columns along X-axis
    index = 1:S.Nx;

end

end