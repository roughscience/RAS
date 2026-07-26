function scales = scaleRange(P, options)
% scaleRange - Get the scale range of a Studiable2D instance
%
% Syntax
%
%     scales = P.scaleRange()
%
% Description
%
%     scaleRange returns the scale range of a Studiable2D instance
%     according to the selected method.
%
% Input arguments
%
%     P        Studiable2D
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
%     % Get the scale range of a Studiable2D instance
%     scales = P.scaleRange();
%
% Example 2
%
%     % Get the scale range of a Studiable2D instance with a selected
%     method
%     scales = P.scaleRange(method = "observable");
%
% See also: Studiable2D, Profile, validateScale
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 26/07/2026

arguments
    P Studiable2D
    options.method (1,1) string {mustBeMember(options.method, ...
        ["full", "observable"])} = "full"

end

% Determine the highest value of lateral resolution
minStudiableScale = P.dx;

% Determine the lowest value of lateral length
maxStudiableScale = P.dx .* (P.Nx - 1);

% Compute the scale range of the Studiable2D instance
switch (options.method)
    case "full"
        scales = [minStudiableScale maxStudiableScale];

    case "observable"
        scales = [(3 .* minStudiableScale) (maxStudiableScale ./ 5)];

end
