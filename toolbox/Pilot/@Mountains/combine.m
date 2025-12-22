function MNT = combine(MNT, request, options)

arguments
    MNT Mountains
    request
    options.batchSize (1,1) double ...
        {mustBeInteger, mustBeGreaterThanOrEqual(options.batchSize, 1)} ...
        = 100
    options.outputFolder (1,1) string = pwd;
    options.outputFile (1,1) string = "out.csv";
    options.convertName (1,1) logical = true;
    options.subset (1,1) string ...
        {mustBeMember(options.subset, ["full", "en", "fr"])} = "full"
end

if isa(request, "string") || isa(request, "char")
    FS = FileSystem(request);

elseif isa(input, "FileSystem")
    FS = request;

else
    error("Second input argument must be " ...
        + "string, char or FileSystem type.");

end

% Get number of files to combine
nFiles = numel(FS.files);

% Initalize counters
writeHeader = true;

batchBegin = 1;

% Open export file
resultFile = fullfile(options.outputFolder, options.outputFile);
fid = fopen(resultFile, "Wt");

if fid == -1
    error("Export file cannot be opened.");

end

while true

    batchEnd = batchBegin + options.batchSize - 1;
    if batchEnd > nFiles
        batchEnd = nFiles;

    end

    resultTable = table;

    parfor ii = batchBegin:batchEnd
        file = FS.files(ii);
        progressMessage = ...
            "Reading file [" + ii + "/" + nFiles + "]: " + file;
        disp(progressMessage);
        currentResult = decodefile(file);
        resultTable = [resultTable; currentResult];

    end

    if options.convertName
        resultTable.Properties.VariableNames = ...
            standardizeVariableNames(...
            resultTable.Properties.VariableNames, ...
            options.subset);

    end

    resultTable = ...
        resultTable(:, sort(resultTable.Properties.VariableNames));
    resultTable = movevars(resultTable, "File", "Before", 1);
    resultTable = movevars(resultTable, "n", "Before", 2);

    if writeHeader
        header = resultTable.Properties.VariableNames.';
        variableNumber = numel(header);
        formatHeader = ...
            "%s" + string(repmat(';%s', 1, variableNumber - 1)) + "\n";
        formatData = ...
            "%s" + string(repmat(';%f', 1, variableNumber - 1)) + "\n";
        fprintf(fid, formatHeader, header{:});

        writeHeader = false;
    end

    resultTable = table2cell(resultTable).';
    fprintf(fid, formatData, resultTable{:});

    if batchEnd == nFiles
        break;
    end

    batchBegin = batchBegin + options.batchSize;
    % iterationCounter = iterationCounter + 1;

end

fclose(fid);
fclose all;

progressMessage = "File combination complete. Result file: " + resultFile;
disp(progressMessage);

end

%% Helper functions
function currentTable = decodefile(filename)

fid = fopen(filename, "r");
data = textscan(fid, "%*s%*s%*s%s%s%*s%*s%*s", ...
    "delimiter", ";", ...
    "CollectOutput", 1);
fclose(fid);

currentTable = table;
counterTable = table;

parameterNames = string(data{1,1}(2:end, 1));
parameterNames = sanitize(parameterNames);
parameterValues = data{1,1}(2:end, 2);

parameterValues = cleanValue(parameterValues);
S = sprintf("%s*", parameterValues{:});
parameterValues = sscanf(S, "%f*");

variableNames = unique(parameterNames);

for variableName = variableNames.'

    variableIndex = find(ismember(parameterNames, variableName));
    nValues = numel(variableIndex);
    currentTable.(variableName)(1:nValues, 1) ...
        = parameterValues(variableIndex);
    counterTable.(variableName) = nValues;

end

currentTable2 = table2cell(currentTable);
currentTable2(isnan(currentTable.Variables)) = {[]};
currentTable = array2table(currentTable2, ...
    "VariableNames", currentTable.Properties.VariableNames);

for variableName = variableNames.'
    currentTable.(variableName)(counterTable.(variableName) + 1:end) = {[]};
end

[~, coreFilename] = fileparts(filename);
currentTable.File(:) = coreFilename;
currentTable.n(:) = (1:height(currentTable)).';

end

function value = cleanValue(value)

% French version
idx = ismember(value(:), 'Motif intérieur');
value(idx) = {'1'};
idx = ismember(value(:), 'Motif au bord');
value(idx) = {'0'};

% French version for MoutainsMap 8.0
idx = ismember(value(:), 'Intérieur');
value(idx) = {'1'};
idx = ismember(value(:), 'Bord');
value(idx) = {'0'};

% English version
idx = ismember(value(:), 'Interior motif');
value(idx) = {'1'};
idx = ismember(value(:), 'Edge motif');
value(idx) = {'0'};

% Replaces special values by NaN value
idx = ismember(value(:), '*****') ...
    | ismember(value(:), '#') ...
    | ismember(value(:), '-nan(ind)');
value(idx) = {'NaN'};

end

function str = sanitize(str)

uniqueStr = unique(str);
newUniqueStr = matlab.lang.makeValidName(uniqueStr);

strDict = dictionary(uniqueStr, newUniqueStr);
str = strDict(str);

end

function str = standardizeVariableNames(str, subset)

arguments
    str (:,1) string
    subset (1,1) string
end

commonStr = getSharedParameter();
languageStr = getLanguageParameter(subset);

convertStr = [commonStr; languageStr];
convertStrSize = size(convertStr);

for ii = 1:convertStrSize(1)
    strIndex = contains(str, convertStr(ii,1));
    str(strIndex) = convertStr(ii,2);

end

% for more speed, ismember can replace contains if name is exact
% idx = contains(str, 'Sq -'); str(idx) = {'Sq'};
% idx = contains(str, 'Ssk -'); str(idx) = {'Ssk'};
% idx = contains(str(:), 'Sku -'); str(idx) = {'Sku'};
% idx = contains(str(:), 'Sp -'); str(idx) = {'Sp'};
% idx = contains(str(:), 'Sv -'); str(idx) = {'Sv'};
% idx = contains(str(:), 'Sz -'); str(idx) = {'Sz'};
% idx = contains(str(:), 'Sa -'); str(idx) = {'Sa'};
% idx = contains(str(:), 'Smr (' ); str(idx) = {'Smr'};
% idx = contains(str(:), 'Smc ('); str(idx) = {'Smc'};
% idx = contains(str(:), 'Sxp ('); str(idx) = {'Sxp'};
% idx = contains(str(:), 'Sal ('); str(idx) = {'Sal'};
% idx = contains(str(:), 'Str ('); str(idx) = {'Str'};
% idx = contains(str(:), 'Sdq -'); str(idx) = {'Sdq'};
% idx = contains(str(:), 'Std ('); str(idx) = {'Std'};
% idx = contains(str(:), 'Sdr -'); str(idx) = {'Sdr'};
% idx = contains(str(:), 'Vm (' ); str(idx) = {'Vm'};
% idx = contains(str(:), 'Vv ('); str(idx) = {'Vv'};
% idx = contains(str(:), 'Vmp ('); str(idx) = {'Vmp'};
% idx = contains(str(:), 'Vmc ('); str(idx) = {'Vmc'};
% idx = contains(str(:), 'Vvc ('); str(idx) = {'Vvc'};
% idx = contains(str(:), 'Vvv'); str(idx) = {'Vvv'};
% idx = contains(str(:), 'Spd ('); str(idx) = {'Spd'};
% idx = contains(str(:), 'Spc ('); str(idx) = {'Spc'};
% idx = contains(str(:), 'S10z ('); str(idx) = {'S10z'};
% idx = contains(str(:), 'S5p ('); str(idx) = {'S5p'};
% idx = contains(str(:), 'S5v ('); str(idx) = {'S5v'};
% idx = contains(str(:), 'Sda ('); str(idx) = {'Sda'};
% idx = contains(str(:), 'Sha ('); str(idx) = {'Sha'};
% idx = contains(str(:), 'Sdv ('); str(idx) = {'Sdv'};
% idx = contains(str(:), 'Shv ('); str(idx) = {'Shv'};
% idx = contains(str(:), 'Sk ('); str(idx) = {'Sk'};
% idx = contains(str(:), 'Spk ('); str(idx) = {'Spk'};
% idx = contains(str(:), 'Svk ('); str(idx) = {'Svk'};
% idx = contains(str(:), 'Smr1 ('); str(idx) = {'Smr1'};
% idx = contains(str(:), 'Smr2 ('); str(idx) = {'Smr2'};
% idx = contains(str(:), 'Spq ('); str(idx) = {'Spq'};
% idx = contains(str(:), 'Svq ('); str(idx) = {'Svq'};
% idx = contains(str(:), 'Smq ('); str(idx) = {'Smq'};
% 
% idx = ismember(str(:), 'Surface - Creux'); str(idx) = {'ValleyProjSurface'};
% idx = ismember(str(:), 'Surface - Pic'); str(idx) = {'PeakProjSurface'};
% idx = ismember(str(:), 'Volume - Creux'); str(idx) = {'ValleyVol'};
% idx = ismember(str(:), 'Volume - Pic'); str(idx) = {'PeakVol'};
% idx = ismember(str(:), 'Prof./Hauteur max. - Creux'); str(idx) = {'ValleyHMax'};
% idx = ismember(str(:), 'Prof./Hauteur max. - Pic'); str(idx) = {'PeakHMax'};
% idx = ismember(str(:), 'Prof./Hauteur moyenne - Creux'); str(idx) = {'ValleyHMoy'};
% idx = ismember(str(:), 'Prof./Hauteur moyenne - Pic'); str(idx) = {'PeakHMoy'};
% 
% idx = contains(str(:), 'Dimension fractale'); str(idx) = {'DimFrac'};
% idx = contains(str(:), 'Profondeur maximale des plis'); str(idx) = {'PMaxPlis'};
% idx = contains(str(:), 'Profondeur moyenne des plis'); str(idx) = {'PMoyPlis'};
% idx = contains(str(:), 'Densité de plis'); str(idx) = {'DensPlis'};
% idx = contains(str(:), 'Nombre de motifs'); str(idx) = {'Nmotifs'};
% idx = contains(str(:), 'Hauteur'); str(idx) = {'Hauteur'};
% idx = contains(str(:), 'Aire'); str(idx) = {'Aire'};
% idx = contains(str(:), 'Volume de mat'); str(idx) = {'VolumeMatiere'};
% idx = contains(str(:), 'Volume de vide'); str(idx) = {'VolumeVide'};
% idx = contains(str(:), 'Volume local'); str(idx) = {'VolumeLocal'};
% idx = contains(str(:), 'Volume - '); str(idx) = {'Volume'};
% idx = contains(str(:), 'Sr1'); str(idx) = {'Sr1'};
% idx = contains(str(:), 'Sr2'); str(idx) = {'Sr2'};
% idx = contains(str(:), 'Ssc'); str(idx) = {'Ssc'};
% idx = contains(str(:), 'Sds'); str(idx) = {'Sds'};
% idx = contains(str(:), 'Sfd'); str(idx) = {'Sfd'};
% idx = contains(str(:), 'Valeur extrême X'); str(idx) = {'ValX'};
% idx = contains(str(:), 'Valeur extrême Y'); str(idx) = {'ValY'};
% idx = contains(str(:), 'Valeur extrême Z'); str(idx) = {'ValZ'};
% idx = contains(str(:), 'Nbre de voisins'); str(idx) = {'Nvoisin'};
% idx = contains(str(:), 'Écart (Pitch)'); str(idx) = {'Epitch'};
% idx = contains(str(:), 'Écart maximum'); str(idx) = {'Emax'};
% idx = contains(str(:), 'Écart minimum'); str(idx) = {'Emin'};
% idx = contains(str(:), 'Coplanéité'); str(idx) = {'Copla'};
% idx = contains(str(:), 'Périmètre'); str(idx) = {'Peri'};
% idx = contains(str(:), 'Diamètre équivalent'); str(idx) = {'Dequi'};
% idx = contains(str(:), 'Diamètre moyen'); str(idx) = {'Dmoy'};
% idx = contains(str(:), 'Diamètre min'); str(idx) = {'Dmin'};
% idx = contains(str(:), 'Diamètre max'); str(idx) = {'Dmax'};
% idx = contains(str(:), 'Angle du diamètre min'); str(idx) = {'AngDmin'};
% idx = contains(str(:), 'Angle du diamètre max'); str(idx) = {'AngDmax'};
% idx = contains(str(:), 'Type de motif'); str(idx) = {'Type_motif'};
% 
% idx = contains(str(:), 'Facteur de forme'); str(idx) = {'Forme'};
% idx = contains(str(:), 'Rapport d''aspect'); str(idx) = {'Aspect'};
% idx = contains(str(:), 'Circularité'); str(idx) = {'Circu'};
% idx = contains(str(:), 'Compacité'); str(idx) = {'Compac'};
% idx = contains(str(:), 'Orientation'); str(idx) = {'Orient'};
% idx = contains(str(:), 'X du centre de la sphère'); str(idx) = {'Xcentre'};
% idx = contains(str(:), 'Y du centre de la sphère'); str(idx) = {'Ycentre'};
% idx = contains(str(:), 'Z du centre de la sphère'); str(idx) = {'Zcentre'};
% idx = contains(str(:), 'Rayon de la sphère'); str(idx) = {'Rsphere'};
% idx = contains(str(:), 'Sbi -'); str(idx) = {'Sbi'};
% idx = contains(str(:), 'Svi -'); str(idx) = {'Svi'};
% idx = contains(str(:), 'Sci -'); str(idx) = {'Sci'};
% 
% idx = contains(str(:), 'Grain n°'); str(idx) = {'Grain_n__'};
% 
% idx = contains(str(:), 'Number of points'); str(idx) = {'Nbpts'};
% idx = contains(str(:), 'Y Max'); str(idx) = {'Ymax'};
% idx = contains(str(:), 'SRC th'); str(idx) = {'SRCthresh'};
% idx = contains(str(:), 'Smooth-r'); str(idx) = {'SRC'};
% idx = contains(str(:), 'Reg. coeff'); str(idx) = {'R2'};
% idx = contains(str(:), '(Asfc)'); str(idx) = {'Asfc'};
% idx = contains(str(:), '(Das)'); str(idx) = {'Das'};
% idx = contains(str(:), '(Smfc)'); str(idx) = {'Smfc'};
% 
% % Mountains Map 8 version
% idx = contains(str(:), 'Sk -'); str(idx) = {'Sk'};
% idx = contains(str(:), 'Smq -'); str(idx) = {'Smq'};
% idx = contains(str(:), 'Spk -'); str(idx) = {'Spk'};
% idx = contains(str(:), 'Spq -'); str(idx) = {'Spq'};
% idx = contains(str(:), 'Svk -'); str(idx) = {'Svk'};
% idx = contains(str(:), 'Svq -'); str(idx) = {'Svq'};
% idx = contains(str(:), 'Local height -'); str(idx) = {'Hlocal'};
% idx = contains(str(:), 'Nombre de voisins -'); str(idx) = {'Nvoisin'};
% idx = contains(str(:), 'Nombre de particules'); str(idx) = {'Nparticle'};
% idx = contains(str(:), 'X of Z-extremum -'); str(idx) = {'ValX'};
% idx = contains(str(:), 'Y of Z-extremum -'); str(idx) = {'ValY'};
% idx = contains(str(:), 'Type d''élément'); str(idx) = {'Type_motif'};
% idx = contains(str(:), 'Rayon (sphère)'); str(idx) = {'Rsphere'};
% idx = contains(str(:), 'X de la valeur extrême Z -'); str(idx) = {'ValX'};
% idx = contains(str(:), 'Y de la valeur extrême Z -'); str(idx) = {'ValY'};
% 
% idx = contains(str(:), 'Bord/Intérieur'); str(idx) = {'Type_motif'};
% idx = contains(str(:), 'Convexité'); str(idx) = {'Convex'};
% idx = contains(str(:), 'Moyenne Z'); str(idx) = {'Zmoy'};
% idx = contains(str(:), 'Nombre de voisins'); str(idx) = {'Nvoisin'};
% idx = contains(str(:), 'Profondeur maximale'); str(idx) = {'PMaxPlis'};
% idx = contains(str(:), 'Profondeur moyenne'); str(idx) = {'PMoyPlis'};
% idx = contains(str(:), 'Périmètre externe'); str(idx) = {'PeriExt'};
% idx = contains(str(:), 'Rayon équivalent'); str(idx) = {'Requi'};
% idx = contains(str(:), 'Solidité'); str(idx) = {'Solid'};
% idx = contains(str(:), 'X de Z-max'); str(idx) = {'ValXZmax'};
% idx = contains(str(:), 'X de Z-min'); str(idx) = {'ValXZmin'};
% idx = contains(str(:), 'X du centre géométrique'); str(idx) = {'Xcentregeo'};
% idx = contains(str(:), 'Y de Z-max'); str(idx) = {'ValYZmax'};
% idx = contains(str(:), 'Y de Z-min'); str(idx) = {'ValYZmin'};
% idx = contains(str(:), 'Y du centre géométrique'); str(idx) = {'Ycentregeo'};
% idx = contains(str(:), 'Z-max'); str(idx) = {'ValZmax'};
% idx = contains(str(:), 'Z-min'); str(idx) = {'ValZmin'};
% idx = contains(str(:), 'Élongation'); str(idx) = {'Elong'};
% idx = contains(str(:), 'Étendue X'); str(idx) = {'EtendueX'};
% idx = contains(str(:), 'Étendue Y'); str(idx) = {'EtendueY'};
% 
% idx = contains(str(:), 'Smr1'); str(idx) = {'Smr1'};
% idx = contains(str(:), 'Smr2'); str(idx) = {'Smr2'};
% idx = contains(str(:), 'Sdc'); str(idx) = {'Sdc'};
% 
% % Mountains Map 9 version
% idx = contains(str(:), 'Sak1 -'); str(idx) = {'Sak1'};
% idx = contains(str(:), 'Sak2 -'); str(idx) = {'Sak2'};
% idx = contains(str(:), 'Sdaq ('); str(idx) = {'Sdaq'};
% idx = contains(str(:), 'Sdax ('); str(idx) = {'Sdax'};
% idx = contains(str(:), 'Sdd ('); str(idx) = {'Sdd'};
% idx = contains(str(:), 'Sddq ('); str(idx) = {'Sddq'};
% idx = contains(str(:), 'Sddx ('); str(idx) = {'Sddx'};
% idx = contains(str(:), 'Sdn ('); str(idx) = {'Sdn'};
% idx = contains(str(:), 'Sdvq ('); str(idx) = {'Sdvq'};
% idx = contains(str(:), 'Sdvx ('); str(idx) = {'Sdvx'};
% idx = contains(str(:), 'Shaq ('); str(idx) = {'Shaq'};
% idx = contains(str(:), 'Shax ('); str(idx) = {'Shax'};
% idx = contains(str(:), 'Shh ('); str(idx) = {'Shh'};
% idx = contains(str(:), 'Shhq ('); str(idx) = {'Shhq'};
% idx = contains(str(:), 'Shhx ('); str(idx) = {'Shhx'};
% idx = contains(str(:), 'Shn ('); str(idx) = {'Shn'};
% idx = contains(str(:), 'Shvq ('); str(idx) = {'Shvq'};
% idx = contains(str(:), 'Shvx ('); str(idx) = {'Shvx'};
% idx = contains(str(:), 'Ssw -'); str(idx) = {'Ssw'};
% idx = contains(str(:), 'Svc ('); str(idx) = {'Svc'};
% idx = contains(str(:), 'Svd ('); str(idx) = {'Svd'};
% idx = contains(str(:), 'Sdar ('); str(idx) = {'Sdar'};
% idx = contains(str(:), 'Sdarq ('); str(idx) = {'Sdarq'};
% idx = contains(str(:), 'Sdarx ('); str(idx) = {'Sdarx'};
% idx = contains(str(:), 'Sded ('); str(idx) = {'Sded'};
% idx = contains(str(:), 'Sdedq ('); str(idx) = {'Sdedq'};
% idx = contains(str(:), 'Sdedx ('); str(idx) = {'Sdedx'};
% idx = contains(str(:), 'Sdff ('); str(idx) = {'Sdff'};
% idx = contains(str(:), 'Sdffq ('); str(idx) = {'Sdffq'};
% idx = contains(str(:), 'Sdffx ('); str(idx) = {'Sdffx'};
% idx = contains(str(:), 'Sdrn ('); str(idx) = {'Sdrn'};
% idx = contains(str(:), 'Sdrnq ('); str(idx) = {'Sdrnq'};
% idx = contains(str(:), 'Sdrnx ('); str(idx) = {'Sdrnx'};
% idx = contains(str(:), 'Shar ('); str(idx) = {'Shar'};
% idx = contains(str(:), 'Sharq ('); str(idx) = {'Sharq'};
% idx = contains(str(:), 'Sharx ('); str(idx) = {'Sharx'};
% idx = contains(str(:), 'Shed ('); str(idx) = {'Shed'};
% idx = contains(str(:), 'Shedq ('); str(idx) = {'Shedq'};
% idx = contains(str(:), 'Shedx ('); str(idx) = {'Shedx'};
% idx = contains(str(:), 'Shff ('); str(idx) = {'Shff'};
% idx = contains(str(:), 'Shffq ('); str(idx) = {'Shffq'};
% idx = contains(str(:), 'Shffx ('); str(idx) = {'Shffx'};
% idx = contains(str(:), 'Shrn ('); str(idx) = {'Shrn'};
% idx = contains(str(:), 'Shrnq ('); str(idx) = {'Shrnq'};
% idx = contains(str(:), 'Shrnx ('); str(idx) = {'Shrnx'};
% idx = contains(str(:), 'Spkx -'); str(idx) = {'Spkx'};
% idx = contains(str(:), 'Svkx -'); str(idx) = {'Svkx'};
% 
% % English version
% idx = contains(str(:), 'Fractal dimension'); str(idx) = {'DimFrac'};
% idx = contains(str(:), 'Maximum depth of furrows'); str(idx) = {'PMaxPlis'};
% idx = contains(str(:), 'Mean depth of furrows'); str(idx) = {'PMoyPlis'};
% idx = contains(str(:), 'Mean density of furrows'); str(idx) = {'DensPlis'};
% idx = contains(str(:), 'Number of motifs'); str(idx) = {'Nmotifs'};
% idx = contains(str(:), 'Height'); str(idx) = {'Hauteur'};
% idx = contains(str(:), 'Area'); str(idx) = {'Aire'};
% idx = contains(str(:), 'Volume - '); str(idx) = {'Volume'};
% idx = contains(str(:), 'X Extremum'); str(idx) = {'ValX'};
% idx = contains(str(:), 'Y Extremum'); str(idx) = {'ValY'};
% idx = contains(str(:), 'Z Extremum'); str(idx) = {'ValZ'};
% idx = contains(str(:), 'Nb of neighbors'); str(idx) = {'Nvoisin'};
% idx = contains(str(:), 'Pitch'); str(idx) = {'Epitch'};
% idx = contains(str(:), 'Max pitch'); str(idx) = {'Emax'};
% idx = contains(str(:), 'Min pitch'); str(idx) = {'Emin'};
% idx = contains(str(:), 'Coflatness'); str(idx) = {'Copla'};
% idx = contains(str(:), 'Perimeter'); str(idx) = {'Peri'};
% idx = contains(str(:), 'Equivalent diameter'); str(idx) = {'Dequi'};
% idx = contains(str(:), 'Mean diameter' ); str(idx) = {'Dmoy'};
% idx = contains(str(:), 'Min diameter angle'); str(idx) = {'AngDmin'};
% idx = contains(str(:), 'Max diameter angle'); str(idx) = {'AngDmax'};
% idx = contains(str(:), 'Min diameter'); str(idx) = {'Dmin'};
% idx = contains(str(:), 'Max diameter'); str(idx) = {'Dmax'};
% idx = contains(str(:), 'Type of motif'); str(idx) = {'Type_motif'};
% 
% idx = contains(str(:), 'Form factor'); str(idx) = {'Forme'};
% idx = contains(str(:), 'Aspect ratio'); str(idx) = {'Aspect'};
% idx = contains(str(:), 'Roundness'); str(idx) = {'Circu'};
% idx = contains(str(:), 'Compactness'); str(idx) = {'Compac'};
% idx = contains(str(:), 'Orientation'); str(idx) = {'Orient'};
% idx = contains(str(:), 'X sphere center'); str(idx) = {'Xcentre'};
% idx = contains(str(:), 'Y Sphere center'); str(idx) = {'Ycentre'};
% idx = contains(str(:), 'Z sphere center'); str(idx) = {'Zcentre'};
% idx = contains(str(:), 'Sphere radius'); str(idx) = {'Rsphere'};

end

function parameterStr = getSharedParameter()

parameterStr = [
                "Sq_", "Sq"
                "Ssk_", "Ssk"
                "Sku_", "Sku"
                "Sp_", "Sp"
                "Sv_", "Sv"
                "Sz_", "Sz"
                "Sa_", "Sa"
                "Smr_", "Smr"
                "Smc_", "Smc"
                "Sxp_", "Sxp"
                "Sal_", "Sal"
                "Str_", "Str"
                "Sdq_", "Sdq"
                "Std_", "Std"
                "Sdr_", "Sdr"
                "Vm_", "Vm"
                "Vv_", "Vv"
                "Vmp_", "Vmp"
                "Vmc_", "Vmc"
                "Vvc_", "Vvc"
                "Vvv_", "Vvv"
                "Spd_", "Spd"
                "Spc_", "Spc"
                "S10z_", "S10z"
                "S5p_", "S5p"
                "S5v_", "S5v"
                "Sda_", "Sda"
                "Sha_", "Sha"
                "Sdv_", "Sdv"
                "Shv_", "Shv"
                "Sk_", "Sk"
                "Spk_", "Spk"
                "Svk_", "Svk"
                "Smr1_", "Smr1"
                "Smr2_", "Smr2"
                "Spq_", "Spq"
                "Svq_", "Svq"
                "Smq_", "Smq"
                "Sr1_", "Sr1"
                "Sr2_", "Sr2"
                "Ssc_", "Ssc"
                "Sds_", "Sds"
                "Sfd_", "Sfd"
                "Sbi_", "Sbi"
                "Svi_", "Svi"
                "Sci_", "Sci"
                "Sk_", "Sk"
                "Smq_", "Smq"
                "Spk_", "Spk"
                "Spq_", "Spq"
                "Svk_", "Svk"
                "Svq_", "Svq"
                "Smr1_", "Smr1"
                "Smr2_", "Smr2"
                "Sdc_", "Sdc"
                "Sak1_", "Sak1"
                "Sak2_", "Sak2"
                "Sdaq_", "Sdaq"
                "Sdax_", "Sdax"
                "Sdd_", "Sdd"
                "Sddq_", "Sddq"
                "Sddx_", "Sddx"
                "Sdn_", "Sdn"
                "Sdvq_", "Sdvq"
                "Sdvx_", "Sdvx"
                "Shaq_", "Shaq"
                "Shax_", "Shax"
                "Shh_", "Shh"
                "Shhq_", "Shhq"
                "Shhx_", "Shhx"
                "Shn_", "Shn"
                "Shvq_", "Shvq"
                "Shvx_", "Shvx"
                "Ssw_", "Ssw"
                "Svc_", "Svc"
                "Svd_", "Svd"
                "Sdar_", "Sdar"
                "Sdarq_", "Sdarq"
                "Sdarx_", "Sdarx"
                "Sded_", "Sded"
                "Sdedq_", "Sdedq"
                "Sdedx_", "Sdedx"
                "Sdff_", "Sdff"
                "Sdffq_", "Sdffq"
                "Sdffx_", "Sdffx"
                "Sdrn_", "Sdrn"
                "Sdrnq_", "Sdrnq"
                "Sdrnx_", "Sdrnx"
                "Shar_", "Shar"
                "Sharq_", "Sharq"
                "Sharx_", "Sharx"
                "Shed_", "Shed"
                "Shedq_", "Shedq"
                "Shedx_", "Shedx"
                "Shff_", "Shff"
                "Shffq_", "Shffq"
                "Shffx_", "Shffx"
                "Shrn_", "Shrn"
                "Shrnq_", "Shrnq"
                "Shrnx_", "Shrnx"
                "Spkx_", "Spkx"
                "Svkx_", "Svkx"
               ];

end

function parameterStr = getLanguageParameter(subset)
    
parameterStr = [];

if ismember(subset, ["full", "fr"])
    parameterStrFr = [
                    "Grain_n_", "GrainID"
                    "Nombre_de_motifs", "MotifNumber"
                    "Hauteur", "Height"
                    "Aire", "Area"
                    "Volume_de_mat", "VolumeCore"
                    "Volume_de_vide", "VolumeVoid"
                    "Volume_local", "VolumeLocal"
                    "Volume_", "Volume"
                    "Dimension_fractale", "DimFrac"
                    "ProfondeurMaximaleDesPlis", "PMaxPlis"
                    "ProfondeurMoyenneDesPlis", "PMoyPlis"
                    "Densit_DePlis", "DensPlis"
                    "XDeLaValeurExtr_meZ", "ValX"
                    "YDeLaValeurExtr_meZ", "ValY"
                    "ValeurExtr_meX", "ValX"
                    "ValeurExtr_meY", "ValY"
                    "ValeurExtr_meZ", "ValZ"
                    "Nbre_de_voisins", "Nvoisin"
                    "x_cart_Pitch", "Epitch"
                    "x_cartMaximum", "Emax"
                    "x_cartMinimum", "Emin"
                    "Coplan_it_", "Copla"
                    "P_rim_tre", "Peri"
                    "AngleDuDiam_treMin", "AngDmin"
                    "AngleDuDiam_treMax", "AngDmax"
                    "Diam_tre_quivalent", "Dequi"
                    "Diam_treMoyen_", "Dmoy"
                    "Diam_treMin_", "Dmin"
                    "Diam_treMax_", "Dmax"
                    "Type_de_motif", "Type_motif"
                    "FacteurDeForme", "Forme"
                    "RapportD_aspect", "Aspect"
                    "Circularit_", "Circu"
                    "Compacit_", "Compac"
                    "Orientation", "Orient"
                    "XDuCentreDeLaSph_re", "Xcentre"
                    "YDuCentreDeLaSph_re", "Ycentre"
                    "ZDuCentreDeLaSph_re", "Zcentre"
                    "Rayon_de_la_sph_re", "Rsphere"
                    "Local_height__", "Hlocal"
                    "Nombre_de_voisins_", "Nvoisin"
                    "NombreDeParticules", "Nparticle"
                    "TypeD__l_ment", "Type_motif"
                    "Rayon_sph_re", "Rsphere"
                    "Bord_Int_rieur", "Type_motif"
                    "Convexit_", "Convex"
                    "MoyenneZ", "Zmoy"
                    "NombreDeVoisins", "Nvoisin"
                    "P_rim_tre_externe", "PeriExt"
                    "Rayon__quivalent", "Requi"
                    "Solidit_", "Solid"
                    "X_de_Z_max", "ValXZmax"
                    "X_de_Z_min", "ValXZmin"
                    "X_du_centre_géométrique", "Xcentregeo"
                    "Y_de_Z_max", "ValYZmax"
                    "Y_de_Z_min", "ValYZmin"
                    "Y_du_centre_g_om_trique", "Ycentregeo"
                    "Z_max", "ValZmax"
                    "Z_min", "ValZmin"
                    "x_longation", "Elong"
                    "x_tendue_X", "EtendueX"
                    "x_tendue_Y", "EtendueY"
                    "LargeurDeFibre", "FiberWidth"
                    "LongueurDeFibre", "FiberLength"
                    "LongueurDuSquelette", "SkeletonLength"
                      ];

    parameterStr = [parameterStr; parameterStrFr];



end


end

