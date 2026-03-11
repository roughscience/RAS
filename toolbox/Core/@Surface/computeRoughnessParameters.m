function results = computeRoughnessParameters(S, options)
% computeRoughnessParameters - Compute roughness parameters of a Surface
% instance
%
% Syntax
%
%     results = S.computeRoughnessParameters()
%
% Description
%
%     computeRoughnessParameters computes roughness parameters according
%     to ISO 25 178-2 standard and stores results in a table.
%
% Input arguments
%
%     S           Surface
%
% Parameter name/value pairs   {default}
% 
%     parameters  string    Parameter or group names to be computed.
%                           Choose from 
%                           ["all";
%                            "height"; "hybrid"; "spatial"; "functional"; 
%                            "sa"; "sp"; "sv"; "sz"; "sq"; "ssk"; "sku";  
%                            "sdq"; "sdr";  "sal"; "str";  "sk"; "smr"; 
%                            "smr"; "smc"; "sdc"; "smrk1"; "smrk2"; "spk";
%                            "svk"; "vmp"; "vmc"; "vvv"; "vvc"]
%                           {"All"}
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
    options.parameters (:,1) string = "All"

end

% Lower case of the parameters argument to avoid case sensitivity
options.parameters = lower(options.parameters);

% Initialize result table
results = table;

% Compute height parameters
if any(ismember(options.parameters, ["all"; "height"; "sa"; "sp"; "sv"; ...
                                     "sz"; "sq"; "ssk"; "sku"]))
    parameters = ISO25178.computeHeightParameters(S);

    if any(ismember(options.parameters, ["all"; "height"; "sa"]))
        results.Sa = parameters.Sa;

    end

    if any(ismember(options.parameters, ["all"; "height"; "sp"]))
        results.Sp = parameters.Sp;

    end

    if any(ismember(options.parameters, ["all"; "height"; "sv"]))
        results.Sv = parameters.Sv;

    end

    if any(ismember(options.parameters, ["all"; "height"; "sz"]))
        results.Sz = parameters.Sz;

    end

    if any(ismember(options.parameters, ["all"; "height"; "sq"]))
        results.Sq = parameters.Sq;

    end

    if any(ismember(options.parameters, ["all"; "height"; "ssk"]))
        results.Ssk = parameters.Ssk;

    end

    if any(ismember(options.parameters, ["all"; "height"; "sku"]))
        results.Sku = parameters.Sku;

    end

end

% Compute hybrid parameters
if any(ismember(options.parameters, ["all"; "hybrid"; "sdq"; "sdr"]))
    parameters = ISO25178.computeHybridParameters(S);

    if any(ismember(options.parameters, ["all"; "hybrid"; "sdq"]))
        results.Sdq = parameters.Sdq;

    end

    if any(ismember(options.parameters, ["all"; "hybrid"; "sdr"]))
        results.Sdr = parameters.Sdr;

    end

end

% Compute spatial parameters
if any(ismember(options.parameters, ["all"; "spatial"; "sal"; "str"]))
    parameters = ISO25178.computeSpatialParameters(S);

    if any(ismember(options.parameters, ["all"; "spatial"; "sal"]))
        results.Sal = parameters.Sal;

    end

    if any(ismember(options.parameters, ["all"; "spatial"; "str"]))
        results.Str = parameters.Str;

    end

end

% Compute functional parameters
if any(ismember(options.parameters, ["all"; "functional"; "sk"; "smr"; ...
                                     "smr"; "smc"; "sdc"; "smrk1"; ...
                                     "smrk2"; "spk"; "svk"; "vmp"; ...
                                     "vmc"; "vvv"; "vvc"]))
    parameters = ISO25178.computeFunctionalParameters(S);

    if any(ismember(options.parameters, ["all"; "functional"; "sk"]))
        results.Sk = parameters.Sk;

    end

    if any(ismember(options.parameters, ["all"; "functional"; "smr"]))
        results.Smr = parameters.Smr;

    end

    if any(ismember(options.parameters, ["all"; "functional"; "smc"]))
        results.Smc = parameters.Smc;

    end

    if any(ismember(options.parameters, ["all"; "functional"; "sdc"]))
        results.Sdc = parameters.Sdc;

    end

    if any(ismember(options.parameters, ["all"; "functional"; "smrk1"]))
        results.Smrk1 = parameters.Smrk1;

    end

    if any(ismember(options.parameters, ["all"; "functional"; "smrk2"]))
        results.Smrk2 = parameters.Smrk2;

    end

    if any(ismember(options.parameters, ["all"; "functional"; "spk"]))
        results.Spk = parameters.Spk;

    end

    if any(ismember(options.parameters, ["all"; "functional"; "svk"]))
        results.Svk = parameters.Svk;

    end

    if any(ismember(options.parameters, ["all"; "functional"; "vmp"]))
        results.Vmp = parameters.Vmp;

    end

    if any(ismember(options.parameters, ["all"; "functional"; "vmc"]))
        results.Vmc = parameters.Vmc;

    end

    if any(ismember(options.parameters, ["all"; "functional"; "vvv"]))
        results.Vvv = parameters.Vvv;

    end

    if any(ismember(options.parameters, ["all"; "functional"; "vvc"]))
        results.Vvc = parameters.Vvc;

    end

end
