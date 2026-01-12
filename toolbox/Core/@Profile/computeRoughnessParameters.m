function results = computeRoughnessParameters(P)
% computeRoughnessParameters - Compute roughness parameters of a Profile instance
%
% Syntax
%
%     results = P.computeRoughnessParameters()
%
% Description
%
%     computeRoughnessParameters computes roughness parameters according to
%     ISO 21 920-2 and stores results in a table
%
% Input arguments
%
%     P     Profile instance (Profile)
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     results     table
%
% Example 1
%
%     % Compute roughness parameters
%     result = P.computeRoughnessParameters();
%
% See also: Profile
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 08/05/2025

arguments
    P Profile
end

% Initialize result table
results = table;

% Compute height parameters
parameters = ISO21920.computeHeightParameters(P);
results.Ra = parameters.Ra;
results.Rp = parameters.Rp;
results.Rpt = parameters.Rpt;
results.Rv = parameters.Rv;
results.Rvt = parameters.Rvt;
results.Rzx = parameters.Rzx;
results.Rz = parameters.Rz;
results.Rt = parameters.Rt;
results.Rq = parameters.Rq;
results.Rsk = parameters.Rsk;
results.Rku = parameters.Rku;

% Compute hybrid parameters
parameters = ISO21920.computeHybridParameters(P);
results.Rdq = parameters.Rdq;
results.Rda = parameters.Rda;
results.Rdt = parameters.Rdt;
results.Rdl = parameters.Rdl;
results.Rdr = parameters.Rdr;

% % Compute spatial parameters
% parameters = ISO21920.computeSpatialparameters(P.autocorrelate());
% results.Ral = parameters.Ral;
