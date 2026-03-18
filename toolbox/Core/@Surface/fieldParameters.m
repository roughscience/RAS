function results = fieldParameters(S, parameters)
% fieldParameters - Compute field parameters of a Surface instance, such as
% Sa, Sq, Sdr, Sdq, Sal, Vmc
%
% Syntax
%
%     results = S.fieldParameters()
%
% Description
%
%     fieldParameters computes roughness parameters according to
%     ISO 25 178-2 standard and stores results in a table.
%
% Input arguments
%
%     S           Surface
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
%     result = S.fieldParameters();
%
% Example 2
%
%     % Compute roughness parameters for a given subset of parameters
%     result = S.fieldParameters(["Sa", "hybrid", "Sal"]);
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
    parameters (:,1) string = "All"

end

% Lower case of the parameters argument to avoid case sensitivity
parameters = lower(parameters);

% Initialize result table
results = table;

% Compute height parameters
if any(ismember(parameters, ["all"; "height"; "sa"; "sp"; "sv"; ...
                             "sz"; "sq"; "ssk"; "sku"]))
    heightParameters = ISO25178.computeHeightParameters(S);

    if any(ismember(parameters, ["all"; "height"; "sa"]))
        results.Sa = heightParameters.Sa;

    end

    if any(ismember(parameters, ["all"; "height"; "sp"]))
        results.Sp = heightParameters.Sp;

    end

    if any(ismember(parameters, ["all"; "height"; "sv"]))
        results.Sv = heightParameters.Sv;

    end

    if any(ismember(parameters, ["all"; "height"; "sz"]))
        results.Sz = heightParameters.Sz;

    end

    if any(ismember(parameters, ["all"; "height"; "sq"]))
        results.Sq = heightParameters.Sq;

    end

    if any(ismember(parameters, ["all"; "height"; "ssk"]))
        results.Ssk = heightParameters.Ssk;

    end

    if any(ismember(parameters, ["all"; "height"; "sku"]))
        results.Sku = heightParameters.Sku;

    end

end

% Compute hybrid parameters
if any(ismember(parameters, ["all"; "hybrid"; "sdq"; "sdr"]))
    hybridParameters = ISO25178.computeHybridParameters(S);

    if any(ismember(parameters, ["all"; "hybrid"; "sdq"]))
        results.Sdq = hybridParameters.Sdq;

    end

    if any(ismember(parameters, ["all"; "hybrid"; "sdr"]))
        results.Sdr = hybridParameters.Sdr;

    end

end

% Compute spatial parameters
if any(ismember(parameters, ["all"; "spatial"; "sal"; "str"]))
    spatialParameters = ISO25178.computeSpatialParameters(S);

    if any(ismember(parameters, ["all"; "spatial"; "sal"]))
        results.Sal = spatialParameters.Sal;

    end

    if any(ismember(parameters, ["all"; "spatial"; "str"]))
        results.Str = spatialParameters.Str;

    end

end

% Compute functional parameters
if any(ismember(parameters, ["all"; "functional"; "sk"; "smr"; ...
                             "smr"; "smc"; "sdc"; "smrk1"; ...
                             "smrk2"; "spk"; "svk"; "vmp"; ...
                             "vmc"; "vvv"; "vvc"]))
    functionalParameters = ISO25178.computeFunctionalParameters(S);

    if any(ismember(parameters, ["all"; "functional"; "sk"]))
        results.Sk = functionalParameters.Sk;

    end

    if any(ismember(parameters, ["all"; "functional"; "smr"]))
        results.Smr = functionalParameters.Smr;

    end

    if any(ismember(parameters, ["all"; "functional"; "smc"]))
        results.Smc = functionalParameters.Smc;

    end

    if any(ismember(parameters, ["all"; "functional"; "sdc"]))
        results.Sdc = functionalParameters.Sdc;

    end

    if any(ismember(parameters, ["all"; "functional"; "smrk1"]))
        results.Smrk1 = functionalParameters.Smrk1;

    end

    if any(ismember(parameters, ["all"; "functional"; "smrk2"]))
        results.Smrk2 = functionalParameters.Smrk2;

    end

    if any(ismember(parameters, ["all"; "functional"; "spk"]))
        results.Spk = functionalParameters.Spk;

    end

    if any(ismember(parameters, ["all"; "functional"; "svk"]))
        results.Svk = functionalParameters.Svk;

    end

    if any(ismember(parameters, ["all"; "functional"; "vmp"]))
        results.Vmp = functionalParameters.Vmp;

    end

    if any(ismember(parameters, ["all"; "functional"; "vmc"]))
        results.Vmc = functionalParameters.Vmc;

    end

    if any(ismember(parameters, ["all"; "functional"; "vvv"]))
        results.Vvv = functionalParameters.Vvv;

    end

    if any(ismember(parameters, ["all"; "functional"; "vvc"]))
        results.Vvc = functionalParameters.Vvc;

    end

end
