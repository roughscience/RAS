function scales = scaleRange(S, options)
% scaleRange - Get the scale range of a Studiable3D instance
%
% Syntax
%
%     scales = S.scaleRange()
%
% Description
%
%     scaleRange returns the scale range of a Studiable3D instance
%     according to the selected method.
%
% Input arguments
%
%     S        Studiable3D
%
% Parameter name/value pairs   {default}
% 
%     method   string       Method for the determination of the scale range
%                           values. Must be either "full" or "observable".
%                           {"full"}
%  
% Output
%
%     scales   double
%
% Example 1
%
%     % Get the scale range of a Studiable3D instance
%     scales = S.scaleRange();
%
% Example 2
%
%     % Get the scale range of a Studiable3D instance with a selected
%     method
%     scales = S.scaleRange(method = "observable");
%
% See also: Studiable3D, Surface, validateScale
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 26/07/2026

arguments
    S Studiable3D
    options.method (1,1) string {mustBeMember(options.method, ...
        ["full", "observable"])} = "full"

end

% Determine the highest value of lateral resolution
minStudiableScale = max([S.dy S.dx]);

% Determine the lowest value of lateral length
maxStudiableScale = min([S.dy .* (S.Ny - 1) S.dx .* (S.Nx - 1)]);

% Compute the scale range of the Studiable3D instance
switch (options.method)
    case "full"
        scales = [minStudiableScale maxStudiableScale];

    case "observable"
        scales = [(3 .* minStudiableScale) (maxStudiableScale ./ 5)];

end
