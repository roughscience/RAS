function results = computeRoughnessParameters(S)
% computeRoughnessParameters - Compute roughness parameters of a Surface instance
%
% Syntax
%
%     results = S.computeRoughnessParameters()
%
% Description
%
%     computeRoughnessParameters computes roughness parameters according to
%     ISO 25 178-2 and stores results in a table
%
% Input arguments
%
%     S     Surface instance (Surface)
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
%     result = S.computeRoughnessParameters();
%
% See also: Surface
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 31/03/2025

arguments
    S Surface
end

% Initialize result table
results = table;

% Compute height parameters
parameters = computeFunctionalParameterseters(S);
results.Sa = parameters.Sa;
results.Sp = parameters.Sp;
results.Sv = parameters.Sv;
results.Sz = parameters.Sz;
results.Sq = parameters.Sq;
results.Ssk = parameters.Ssk;
results.Sku = parameters.Sku;

% Compute hybrid parameters
parameters = computeFunctionalParameterseters(S);
results.Sdq = parameters.Sdq;
results.Sdr = parameters.Sdr;

% Compute spatial parameters
parameters = computeFunctionalParametersmeters(S.autocorrelation);
results.Sal = parameters.Sal;
results.Str = parameters.Str;

% Compute functional parameters
parameters = computeFunctionalParametersarameters(S);
results.Sk = parameters.Sk;
results.Smr = parameters.Smr;
results.Smc = parameters.Smc;
results.Sdc = parameters.Sdc;
results.Smrk1 = parameters.Smrk1;
results.Smrk2 = parameters.Smrk2;
results.Spk = parameters.Spk;
results.Svk = parameters.Svk;
results.Vmp = parameters.Vmp;
results.Vmc = parameters.Vmc;
results.Vvv = parameters.Vvv;
results.Vvc = parameters.Vvc;
