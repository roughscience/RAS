function P = update(P, Z)
% update - Update a Studiable2D instance with new Z data
%
% Syntax
%
%     P = P.update(Z)
%
% Description
%
%     update updates a Studiable2D instance with new Z data. Properties Nx
%     and Ny are also updated, but resolution properties dx, dy, dz are
%     kept.
%
% Input arguments
%
%     P      Studiable2D instance (Studiable2D)
%     Z      Double
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     P      Studiable2D instance (Studiable2D)
%
% Example 1
%
%     % Update Z field of a Surface instance
%     P = Profile(512, [0.1 1e-8];
%     Z = rand(480, 1);
%     P = P.update(Z);
%
% See also: Studiable2D, Profile, Series
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 27/02/2026

arguments
    P Studiable2D
    Z (:,1) double
end

% Update size properties of the Studiable3D instance
[P.Nx, ~] = size(Z);

% Update Z property of the Studiable3D instance
P.Z = Z;

% Update non-measured points percentage in the new Z data
P.NMPpercent = 100 .* sum(isnan(P.Z), "all") ./ P.Nx;