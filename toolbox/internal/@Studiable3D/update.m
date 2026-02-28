function S = update(S, Z)
% update - Update a Studiable3D instance with new Z data
%
% Syntax
%
%     S = S.update(Z)
%
% Description
%
%     update updates a Studiable3D instance with new Z data. Properties Nx
%     and Ny are also updated, but resolution properties dx, dy, dz are
%     kept.
%
% Input arguments
%
%     S      Studiable3D instance (Studiable3D)
%     Z      Double
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     S      Studiable3D instance (Studiable3D)
%
% Example 1
%
%     % Update Z field of a Surface instance
%     S = Surface(512, [0.1 0.1 1e-8];
%     Z = rand(480, 640);
%     S = S.update(Z);
%
% See also: Studiable3D, Surface, Series
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 24/02/2026

arguments
    S Studiable3D
    Z double
end

% Update size properties of the Studiable3D instance
[S.Ny, S.Nx] = size(Z);

% Update Z property of the Studiable3D instance
S.Z = Z;

% Update non-measured points percentage in the new Z data
S.NMPpercent = 100 .* sum(isnan(S.Z), "all") ./ (S.Ny .* S.Nx);