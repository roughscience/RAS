function map = rainbow(m)
% rainbow - Compute a rainbow colormap
%
% Syntax
%
%     map = rainbow(m)
%
% Description
%
%     rainbow computes a rainbow colormap for m values.
%
% Input arguments
%
%     m           double
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     map         double
%
% Example 1
%
%     % Get a rainbow colormap
%     cmap = Colormap.rainbow();
%
% Example 2
%
%     % Get a rainbow colormap for 128 values
%     cmap = Colormap.rainbow(128);
%
% See also: Colormap
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 23/09/2026

arguments
    m (1,1) double {mustBeInteger, mustBePositive} = ...
                    size(get(groot, "DefaultFigureColormap"), 1);

end

% Constant values
BLUE  = [0 0 1];
RED   = [1 0 0];
BLACK = [0 0 0];
WHITE = [1 1 1];

% Get the jet colormap as a base
map = jet(m);

% Find color position in the colormap for blue and red
[~, blueIdx] = ismembertol(BLUE, map, 1E-4, ByRows = true);
[~, redIdx] = ismembertol(RED, map, 1E-4, ByRows = true);

% Extract base colormap colors between blue and red
map = map(blueIdx:redIdx,:);

% Define colormap segments from black to blue
cmapToBlack = [linspace(BLACK(:,1), map(1,1), blueIdx).' ...
               linspace(BLACK(:,2), map(1,2), blueIdx).' ...
               linspace(BLACK(:,3), map(1,3), blueIdx).'];
cmapToBlack = cmapToBlack(1:end-1,:);

% Define colormap segments from red to white
cmapToWhite = [linspace(map(end,1), WHITE(:,1), m - redIdx + 1).' ...
               linspace(map(end,2), WHITE(:,2), m - redIdx + 1).' ...
               linspace(map(end,3), WHITE(:,3), m - redIdx + 1).'];
cmapToWhite = cmapToWhite(2:end,:);

% Concatenate colormap segments with base colormap
map = [cmapToBlack; map; cmapToWhite];
