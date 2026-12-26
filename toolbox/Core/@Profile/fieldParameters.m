function results = fieldParameters(P, parameters)
% fieldParameters - Compute field parameters of a Profile instance, such as
% Ra, Rq, Rt
%
% Syntax
%
%     results = P.fieldParameters()
%
% Description
%
%     fieldParameters computes roughness parameters according to
%     ISO 21 920-2 and stores results in a table.
%
% Input arguments
%
%     P           Profile
%     parameters  string    Parameter or group names to be computed.
%                           Choose from 
%                           ["all";
%                            "height"; "hybrid"; 
%                            "ra"; "rp"; "rpt"; "rv"; "rvt"; "rzx"; "rz";
%                            "rt"; "rq"; "rsk"; "rku"; "rdq"; "rda"; "rdt";
%                            "rdl"; "rdr"; "rk"; "rmr"; "rmc"; "rdc";
%                            "rmrk1"; "rmrk2"; "rpk"; "rvk"; "rpkx";
%                            "rvkx"; "rak1"; "rak2"; "rvm"; "riv"; "rvmp";
%                            "rvmc"; "rvvv"; "rvvc"]
%                           {"All"}
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     results      table
%
% Example 1
%
%     % Compute roughness parameters
%     result = P.fieldParameters();
%
%
% Example 2
%
%     % Compute roughness parameters for a given subset of parameters
%     result = P.fieldParameters(["Ra", "hybrid", "Rt"]);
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
    parameters (:,1) string = "All"

end

% Lower case of the parameters argument to avoid case sensitivity
parameters = lower(parameters);

% Initialize result table
results = table;

% Compute height parameters
if any(ismember(parameters, ["all"; "height"; "ra"; "rp"; "rpt"; "rv"; ...
                             "rvt"; "rzx"; "rz"; "rt"; "rq"; "rsk"; ...
                             "rku"]))
    heightParametersValues = ISO21920.heightParameters(P);

    if any(ismember(parameters, ["all"; "height"; "rq"]))
        results.Rq = heightParametersValues.Rq;

    end
    
    if any(ismember(parameters, ["all"; "height"; "rsk"]))
        results.Rsk = heightParametersValues.Rsk;

    end
    
    if any(ismember(parameters, ["all"; "height"; "rku"]))
        results.Rku = heightParametersValues.Rku;

    end

    if any(ismember(parameters, ["all"; "height"; "rt"]))
        results.Rt = heightParametersValues.Rt;

    end

    if any(ismember(parameters, ["all"; "height"; "rpt"]))
        results.Rpt = heightParametersValues.Rpt;

    end

    if any(ismember(parameters, ["all"; "height"; "rp"]))
        results.Rp = heightParametersValues.Rp;

    end


    if any(ismember(parameters, ["all"; "height"; "rvt"]))
        results.Rvt = heightParametersValues.Rvt;

    end

    if any(ismember(parameters, ["all"; "height"; "rv"]))
        results.Rv = heightParametersValues.Rv;

    end

    if any(ismember(parameters, ["all"; "height"; "rzx"]))
        results.Rzx = heightParametersValues.Rzx;

    end
    
    if any(ismember(parameters, ["all"; "height"; "rz"]))
        results.Rz = heightParametersValues.Rz;

    end

    if any(ismember(parameters, ["all"; "height"; "ra"]))
        results.Ra = heightParametersValues.Ra;

    end
    
end

% Compute hybrid parameters
if any(ismember(parameters, ["all"; "hybrid"; "rdq"; "rda"; "rdt"; ...
                             "rdl"; "rdr"]))
    hybridParametersValues = ISO21920.hybridParameters(P);

    if any(ismember(parameters, ["all"; "hybrid"; "rdq"]))
        results.Rdq = hybridParametersValues.Rdq;

    end

    if any(ismember(parameters, ["all"; "hybrid"; "rda"]))
        results.Rda = hybridParametersValues.Rda;

    end

    if any(ismember(parameters, ["all"; "hybrid"; "rdt"]))
        results.Rdt = hybridParametersValues.Rdt;

    end

    if any(ismember(parameters, ["all"; "hybrid"; "rdl"]))
        results.Rdl = hybridParametersValues.Rdl;

    end

    if any(ismember(parameters, ["all"; "hybrid"; "rdr"]))
        results.Rdr = hybridParametersValues.Rdr;

    end

end

% Compute functional parameters
if any(ismember(parameters, ["all"; "functional"; "rk"; "rmr"; "rmc"; ...
                             "rdc"; "rmrk1"; "rmrk2"; "rpk"; "rvk"; ...
                             "rpkx"; "rvkx"; "rak1"; "rak2"; "rvm"; ...
                             "rvv"; "rvmp"; "rvmc"; "rvvv"; "rvvc"]))
    functionalParametersValues = ISO21920.functionalParameters(P);

    if any(ismember(parameters, ["all"; "functional"; "rmr"]))
        results.Rmr = functionalParametersValues.Rmr;

    end

    if any(ismember(parameters, ["all"; "functional"; "rmc"]))
        results.Rmc = functionalParametersValues.Rmc;

    end

    if any(ismember(parameters, ["all"; "functional"; "rdc"]))
        results.Rdc = functionalParametersValues.Rdc;

    end

    if any(ismember(parameters, ["all"; "functional"; "rvm"]))
        results.Rvm = functionalParametersValues.Rvm;

    end

    if any(ismember(parameters, ["all"; "functional"; "rvv"]))
        results.Rvv = functionalParametersValues.Rvv;

    end

    if any(ismember(parameters, ["all"; "functional"; "rvmp"]))
        results.Rvmp = functionalParametersValues.Rvmp;

    end

    if any(ismember(parameters, ["all"; "functional"; "rvmc"]))
        results.Rvmc = functionalParametersValues.Rvmc;

    end

    if any(ismember(parameters, ["all"; "functional"; "rvvc"]))
        results.Rvvc = functionalParametersValues.Rvvc;

    end

    if any(ismember(parameters, ["all"; "functional"; "rvvv"]))
        results.Rvvv = functionalParametersValues.Rvvv;

    end

    if any(ismember(parameters, ["all"; "functional"; "rk"]))
        results.Rk = functionalParametersValues.Rk;

    end

    if any(ismember(parameters, ["all"; "functional"; "rpk"]))
        results.Rpk = functionalParametersValues.Rpk;

    end

    if any(ismember(parameters, ["all"; "functional"; "rvk"]))
        results.Rvk = functionalParametersValues.Rvk;

    end

    if any(ismember(parameters, ["all"; "functional"; "rmrk1"]))
        results.Rmrk1 = functionalParametersValues.Rmrk1;

    end

    if any(ismember(parameters, ["all"; "functional"; "rmrk2"]))
        results.Rmrk2 = functionalParametersValues.Rmrk2;

    end

    if any(ismember(parameters, ["all"; "functional"; "rak1"]))
        results.Rak1 = functionalParametersValues.Rak1;

    end

    if any(ismember(parameters, ["all"; "functional"; "rak2"]))
        results.Rak2 = functionalParametersValues.Rak2;

    end

    if any(ismember(parameters, ["all"; "functional"; "rpkx"]))
        results.Rpkx = functionalParametersValues.Rpkx;

    end

    if any(ismember(parameters, ["all"; "functional"; "rvkx"]))
        results.Rvkx = functionalParametersValues.Rvkx;

    end

end

