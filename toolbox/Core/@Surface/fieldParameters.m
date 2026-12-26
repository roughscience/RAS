function results = fieldParameters(S, parameters)
% fieldParameters - Compute field parameters of a Surface instance, such as
% Sa, Sq, Sdr, Sdq, Sal, Vmc, Vmp, etc.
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
%                            "svk"; "spkx"; "svkx"; "sak1"; "sak2"; "vm";
%                            "vv"; "vmp"; "vmc"; "vvv"; "vvc"]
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
    heightParametersValues = ISO25178.heightParameters(S);

    if any(ismember(parameters, ["all"; "height"; "sq"]))
        results.Sq = heightParametersValues.Sq;

    end

    if any(ismember(parameters, ["all"; "height"; "ssk"]))
        results.Ssk = heightParametersValues.Ssk;

    end

    if any(ismember(parameters, ["all"; "height"; "sku"]))
        results.Sku = heightParametersValues.Sku;

    end

    if any(ismember(parameters, ["all"; "height"; "sp"]))
        results.Sp = heightParametersValues.Sp;

    end

    if any(ismember(parameters, ["all"; "height"; "sv"]))
        results.Sv = heightParametersValues.Sv;

    end

    if any(ismember(parameters, ["all"; "height"; "sz"]))
        results.Sz = heightParametersValues.Sz;

    end

    if any(ismember(parameters, ["all"; "height"; "sa"]))
        results.Sa = heightParametersValues.Sa;

    end

end

% Compute spatial parameters
if any(ismember(parameters, ["all"; "spatial"; "sal"; "str"]))
    spatialParametersValues = ISO25178.spatialParameters(S);

    if any(ismember(parameters, ["all"; "spatial"; "sal"]))
        results.Sal = spatialParametersValues.Sal;

    end

    if any(ismember(parameters, ["all"; "spatial"; "str"]))
        results.Str = spatialParametersValues.Str;

    end

end

% Compute hybrid parameters
if any(ismember(parameters, ["all"; "hybrid"; "sdq"; "sdr"]))
    hybridParametersValues = ISO25178.hybridParameters(S);

    if any(ismember(parameters, ["all"; "hybrid"; "sdq"]))
        results.Sdq = hybridParametersValues.Sdq;

    end

    if any(ismember(parameters, ["all"; "hybrid"; "sdr"]))
        results.Sdr = hybridParametersValues.Sdr;

    end

end

% Compute functional parameters
if any(ismember(parameters, ["all"; "functional"; "sk"; "smr"; ...
                             "smr"; "smc"; "sdc"; "smrk1"; ...
                             "smrk2"; "spk"; "svk"; "spkx"; "svkx"; ...
                             "sak1"; "sak2"; "vm"; "vv"; "vmp"; "vmc"; ...
                             "vvv"; "vvc"]))
    functionalParametersValues = ISO25178.functionalParameters(S);

    if any(ismember(parameters, ["all"; "functional"; "smr"]))
        results.Smr = functionalParametersValues.Smr;

    end

    if any(ismember(parameters, ["all"; "functional"; "smc"]))
        results.Smc = functionalParametersValues.Smc;

    end

    if any(ismember(parameters, ["all"; "functional"; "sdc"]))
        results.Sdc = functionalParametersValues.Sdc;

    end

    if any(ismember(parameters, ["all"; "functional"; "vm"]))
        results.Vm = functionalParametersValues.Vm;

    end

    if any(ismember(parameters, ["all"; "functional"; "vv"]))
        results.Vv = functionalParametersValues.Vv;

    end

    if any(ismember(parameters, ["all"; "functional"; "vmp"]))
        results.Vmp = functionalParametersValues.Vmp;

    end

    if any(ismember(parameters, ["all"; "functional"; "vmc"]))
        results.Vmc = functionalParametersValues.Vmc;

    end

    if any(ismember(parameters, ["all"; "functional"; "vvc"]))
        results.Vvc = functionalParametersValues.Vvc;

    end

    if any(ismember(parameters, ["all"; "functional"; "vvv"]))
        results.Vvv = functionalParametersValues.Vvv;

    end

    if any(ismember(parameters, ["all"; "functional"; "sk"]))
        results.Sk = functionalParametersValues.Sk;

    end

    if any(ismember(parameters, ["all"; "functional"; "spk"]))
        results.Spk = functionalParametersValues.Spk;

    end

    if any(ismember(parameters, ["all"; "functional"; "svk"]))
        results.Svk = functionalParametersValues.Svk;

    end

    if any(ismember(parameters, ["all"; "functional"; "smrk1"]))
        results.Smrk1 = functionalParametersValues.Smrk1;

    end

    if any(ismember(parameters, ["all"; "functional"; "smrk2"]))
        results.Smrk2 = functionalParametersValues.Smrk2;

    end

    if any(ismember(parameters, ["all"; "functional"; "sak1"]))
        results.Sak1 = functionalParametersValues.Sak1;

    end

    if any(ismember(parameters, ["all"; "functional"; "sak2"]))
        results.Sak2 = functionalParametersValues.Sak2;

    end

    if any(ismember(parameters, ["all"; "functional"; "spkx"]))
        results.Spkx = functionalParametersValues.Spkx;

    end

    if any(ismember(parameters, ["all"; "functional"; "svkx"]))
        results.Svkx = functionalParametersValues.Svkx;

    end

end
