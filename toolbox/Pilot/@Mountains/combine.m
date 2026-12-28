function MNT = combine(MNT, request, options)
% combine - Combine result .csv files exported from MountainsMap batch
% mode
%
% Syntax
%
%     MNT = MNT.combine(request, options)
%
% Description
%
%     combine imports result .csv files exported from MountainsMap batch
%     mode as tables and concatenate all data into a table.
%
% Input arguments
%
%     MNT           Mountains
%     request       string    Pattern for file detection
%                             (e.g., "*.csv")
%
% Parameter name/value pairs   {default}
% 
%     batchSize     double    Number of files to process per batch
%                             {100}
%     outputFolder  string    Path where to export the output file
%                             {pwd}
%     outputFile    string    Filename of the output file
%                             {"out.csv"}
%     convertNames  logical   Boolean to specify if variable names
%                             should be converted to standard names
%                             {false}
%     subset        string    Language subset for variable name
%                             conversion ["full", "en", "fr"]
%                             {"full"}
%
% Output
%
%     MNT           Mountains
%
% Example 1
%
%     % Configure a Mountains instance, run batch and combine result
%     % files
%     mnt = Mountains(version = "9");
%     mnt.studiables = mnt.studiables.addFiles("*.sur");
%     mnt.templates = mnt.templates.addFiles("roughnessparameters.mnt");
%     mnt.outputs = mnt.outputs.addOutput(...
%                               ResultOutput());
%     mnt.run();
%     mnt.combine("roughnessparameters*.csv");
%
% See also: Mountains, OutputCollection
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 23/12/2025

arguments
    MNT Mountains
    request
    options.batchSize (1,1) double ...
        {mustBeInteger, mustBeGreaterThanOrEqual(options.batchSize, 1)} ...
        = 100
    options.outputFolder (1,1) string = pwd;
    options.outputFile (1,1) string = "out.csv";
    options.convertNames (1,1) logical = false;
    options.subset (1,1) string ...
        {mustBeMember(options.subset, ["full", "en", "fr"])} = "full"

end

% Check type of the request input argument
if isa(request, "string") || isa(request, "char")
    % If string or char, use value to create a FileSystem instance
    FS = FileSystem(request, fullPath = true);

elseif isa(request, "FileSystem")
    % If FileSystem instance, use the FileSystem instance
    FS = request;

else
    % Raise error if unsuitable type for the request input argument
    error("RAS:Mountains:Combine:IncompatibleRequestArgumentType", ...
        "Second input argument must be string, char or FileSystem type.");

end

% Get number of files to combine
nFiles = numel(FS.files);

% Initialize boolean specifying if header should be written for the current
% loop iteration
writeHeader = true;

% Determine current file batch beginning index
batchBegin = 1;

% Open export file
resultFile = fullfile(options.outputFolder, options.outputFile);
fid = fopen(resultFile, "Wt");

% Raise error if export file cannot be opened
if fid == -1
    % Raise error if file is not opened
    error("RAS:File:FileCannotBeOpened", ...
          "Unable to open file " + resultFile + ".");

end

% Main do while conditions
while true
    % Determine current file batch ending index
    batchEnd = batchBegin + options.batchSize - 1;
    if batchEnd > nFiles
        batchEnd = nFiles;

    end

    % Initialize resultTable
    resultTable = table;

    % Parallel loop on the file list of the current batch
    parfor ii = batchBegin:batchEnd
        % Get current filename
        file = FS.files(ii);

        % Write progress message
        progressMessage = ...
            "Reading file [" + ii + "/" + nFiles + "]: " + file;
        disp(progressMessage);

        % Import data from file
        currentResult = decodeFile(file);

        % Concatenate data into the resultTable
        resultTable = [resultTable; currentResult];

    end

    % Convert variable names if required
    if options.convertNames
        % Standardize variable names
        standardizedNames = standardizeVariableNames(...
                            resultTable.Properties.VariableNames, ...
                            options.subset);

        % If some variable names are duplicated
        if ~(numel(standardizedNames) == numel(unique(standardizedNames)))
            % Add an ID to duplicated names to make them unique
            % This is necessary as tables do not allowed duplicated
            % variable names
            standardizedNames = getUniqueVariableNames(standardizedNames);

        end

        resultTable.Properties.VariableNames = standardizedNames;

    end

    % Sort variables in the resultTable
    resultTable = ...
        resultTable(:, sort(resultTable.Properties.VariableNames));
    resultTable = movevars(resultTable, "File", "Before", 1);
    resultTable = movevars(resultTable, "n", "Before", 2);

    if writeHeader
        % Define header variables
        header = resultTable.Properties.VariableNames.';

        % Get number of variables to export
        variableNumber = numel(header);

        % Determine header format
        formatHeader = ...
            "%s" + string(repmat(';%s', 1, variableNumber - 1)) + "\n";

        % Determine data format
        formatData = ...
            "%s" + string(repmat(';%f', 1, variableNumber - 1)) + "\n";

        % Write header into the export file
        fprintf(fid, formatHeader, header{:});

        % Set boolean to false to avoid repeated writing of header into the
        % export file
        writeHeader = false;

    end

    % Write data into the export file
    resultTable = table2cell(resultTable).';
    fprintf(fid, formatData, resultTable{:});

    % Break while condition if all files were processed
    if batchEnd == nFiles
        break;

    end

    % Determine next file batch beginning index
    batchBegin = batchBegin + options.batchSize;

end

% Close all files to process and file to export
fclose(fid);
fclose all;

% Write progress message at the end of the process
progressMessage = "File combination complete. Result file: " + resultFile;
disp(progressMessage);

end

%% Helper functions
function currentTable = decodeFile(filename)
% Import data from file and format data into a table

% Open file
fid = fopen(filename, "r");

if fid == -1
    % Raise error if file to processed cannot be opened
    error("RAS:File:FileCannotBeOpened", ...
          "Unable to open file " + filename + ".");

end

% Read data from file
data = textscan(fid, "%*s%*s%*s%s%s%*s%*s%*s", ...
    "delimiter", ";", ...
    "CollectOutput", 1);

% Open file
fclose(fid);

% Initialize currentTable and counterTable as tables
currentTable = table;
counterTable = table;

% Get parameter names from data
parameterNames = string(data{1,1}(2:end, 1));

% Sanitize parameter names
parameterNames = sanitize(parameterNames);

% Get parameter values from data
parameterValues = data{1,1}(2:end, 2);

% Convert parameter values to double
parameterValues = cleanValue(parameterValues);
S = sprintf("%s*", parameterValues{:});
parameterValues = sscanf(S, "%f*");

% Get variable names
variableNames = unique(parameterNames);

% Loop on the variable names
for variableName = variableNames.'
    % Get indexes for the current variable from data
    variableIndex = find(ismember(parameterNames, variableName));

    % Determine number of observations in data for the current variable
    nValues = numel(variableIndex);

    % Format current variable into table shape
    currentTable.(variableName)(1:nValues, 1) ...
        = parameterValues(variableIndex);

    % Store number of observations in data for the current variable
    counterTable.(variableName) = nValues;

end

% Sanitize empty values in the currentTable
currentTable2 = table2cell(currentTable);
currentTable2(isnan(currentTable.Variables)) = {[]};
currentTable = array2table(currentTable2, ...
    "VariableNames", currentTable.Properties.VariableNames);

% Clean values outside number of observations for each variable in the
% currentTable
for variableName = variableNames.'
    currentTable.(variableName)(counterTable.(variableName) + 1:end) ...
        = {[]};

end

% Add current filename to a File variable in the currentTable
[~, coreFilename] = fileparts(filename);
currentTable.File(:) = coreFilename;

% Add observation indexes in the currentTable
currentTable.n(:) = (1:height(currentTable)).';

end

function value = cleanValue(value)
% Sanitize missing parameter values

% Sanitize motif type from french for MountainsMap 7.4 and older
idx = ismember(value(:), "Motif intérieur");
value(idx) = {"1"};
idx = ismember(value(:), "Motif au bord");
value(idx) = {"0"};

% Sanitize motif type from french for MountainsMap 8.0 and newer
idx = ismember(value(:), "Intérieur");
value(idx) = {"1"};
idx = ismember(value(:), "Bord");
value(idx) = {"0"};

% Sanitize motif type from english for MountainsMap 7.4 and older
idx = ismember(value(:), "Interior motif");
value(idx) = {"1"};
idx = ismember(value(:), "Edge motif");
value(idx) = {"0"};

% Sanitize motif type from english for MountainsMap 8.0 and newer
idx = ismember(value(:), "Interior");
value(idx) = {"1"};
idx = ismember(value(:), "Edge");
value(idx) = {"0"};
idx = ismember(value(:), "Open");
value(idx) = {"1"};
idx = ismember(value(:), "Close");
value(idx) = {"0"};

% Replaces special values by NaN value
idx = ismember(value(:), "*****") ...
    | ismember(value(:), "#") ...
    | ismember(value(:), "-nan(ind)");
value(idx) = {"NaN"};

end

function str = sanitize(str)
% Sanitize variable names

% Get unique variable names
uniqueStr = unique(str);

% Convert unique variable names to valid names
newUniqueStr = matlab.lang.makeValidName(uniqueStr);

% Create dictionary for name conversion
strDict = dictionary(uniqueStr, newUniqueStr);

% Convert variable names to valid names
str = strDict(str);

end

function str = standardizeVariableNames(str, subset)
% Convert variable names to standardized names

arguments
    str (:,1) string
    subset (1,1) string

end

% Get string array for the shared parameter name look-up table
commonStr = getSharedParameter();

% Get string array for the language-specific parameter name look-up table
languageStr = getLanguageParameter(subset);

% Concatenate string arrays defining look-up tables
convertStr = [commonStr; languageStr];

% Get size of the conversion string arrays
convertStrSize = size(convertStr);

% Loop over each conversion set from the look-up table
for ii = 1:convertStrSize(1)
    % Convert variable names
    strIndex = contains(str, convertStr(ii,1));
    str(strIndex) = convertStr(ii,2);

end

end

function parameterStr = getSharedParameter()
% Define string array containing shared parameter look-up table

% Define look-up table string array for shared parameters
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
                "Smrk1_", "Smrk1"
                "Smrk2_", "Smrk2"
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
% Define string array containing language-specific parameter look-up table
    
% Initialize parameter string array for the language-specific parameter
% look-up table
parameterStr = [];

if ismember(subset, ["full", "fr"])
    % If subset is "full" or "fr", define parameter string array for french
    parameterStrFr = [
                    "Grain_n_", "GrainID"
                    "Nombre_de_motifs", "MotifNumber"
                    "Hauteur", "Height"
                    "AireProjet_e", "ProjectedArea"
                    "Aire", "Area"
                    "Volume_de_mat", "VolumeOfMaterial"
                    "Volume_de_vide", "VolumeOfVoid"
                    "Volume_local", "LocalVolume"
                    "Volume_", "Volume"
                    "Dimension_fractale", "FractalDimension"
                    "ProfondeurMaximaleDesPlis", "FurrowsMaxDepth"
                    "ProfondeurMoyenneDesPlis", "FurrowsMeanDepth"
                    "Densit_DePlis", "FurrowsDensity"
                    "XDeLaValeurExtr_meZ", "ExtremeZX"
                    "YDeLaValeurExtr_meZ", "ExtremeZY"
                    "ValeurExtr_meX", "ExtremeZX"
                    "ValeurExtr_meY", "ExtremeZY"
                    "ValeurExtr_meZ", "ExtremeZ"
                    "x_cart__pitch__Maximum", "MaxPitch"
                    "x_cart__pitch__Minimum", "MinPitch"
                    "x_cart_Pitch_", "Pitch"
                    "Coplan_it_", "Coflatness"
                    "P_rim_tre", "Perimeter"
                    "AngleDuDiam_treMin", "MinDiameterAngle"
                    "AngleDuDiam_treMax", "MaxDiameterAngle"
                    "Diam_tre_quivalent", "EquivalentDiameter"
                    "Diam_treMoyen", "MeanDiameter"
                    "Diam_treMin", "MinDiameter"
                    "Diam_treMax", "MaxDiameter"
                    "Type_de_motif", "MotifType"
                    "FacteurDeForme", "FormFactor"
                    "RapportD_aspect", "AspectRatio"
                    "Circularit_", "Roundness"
                    "Compacit_", "Compactness"
                    "Orientation", "Orientation"
                    "XDuCentreDeLaSph_re", "SphereCenterX"
                    "YDuCentreDeLaSph_re", "SphereCenterY"
                    "ZDuCentreDeLaSph_re", "SphereCenterZ"
                    "Rayon_de_la_sph_re", "SphereRadius"
                    "Local_height__", "LocalHeight"
                    "Nombre_de_voisins", "NumberOfNeighbors"
                    "NombreDeParticules", "NumberOfParticles"
                    "TypeD__l_ment", "MotifType"
                    "Rayon_sph_re", "SphereRadius"
                    "Bord_Int_rieur", "MotifType"
                    "Convexit_", "Convexity"
                    "MoyenneZ", "MeanZ"
                    "NombreDeVoisins", "NumberOfNeighbors"
                    "P_rim_tre_externe", "ExternalPerimeter"
                    "Rayon__quivalent", "EquivalentRadius"
                    "Solidit_", "Solidity"
                    "X_de_Z_max", "ZMaxX"
                    "X_de_Z_min", "ZMinX"
                    "X_du_centre_géométrique", "GeometricCenterX"
                    "Y_de_Z_max", "ZMaxY"
                    "Y_de_Z_min", "ZMinY"
                    "Y_du_centre_g_om_trique", "GeometricCenterY"
                    "Z_max", "ZMax"
                    "Z_min", "ZMin"
                    "x_longation", "Elongation"
                    "x_tendue_X", "ExtentX"
                    "x_tendue_Y", "ExtentY"
                    "LargeurDeFibre", "FiberWidth"
                    "LongueurDeFibre", "FiberLength"
                    "LongueurDuSquelette", "SkeletonLength"
                    "Couverture", "Coverage"
                      ];

    % Concatenate french subset to the parameter string array look-up table
    parameterStr = [parameterStr; parameterStrFr];

end

% if ismember(subset, ["full", "en"])
%     % If subset is "full" or "en", define parameter string array for
%     % english
%     parameterStrEN = [
%                     "Height", "Height"
%                     "ProjectedArea", "ProjectedArea"
%                     "Area_", "Area"
%                     "VolumeOfMaterial", "VolumeOfMaterial"
%                     "VolumeOfVoid", "VolumeOfVoid"
%                     "LocalVolume", "LocalVolume"
%                     "Volume", "Volume"
%                     "MaximumDepthOfFurrows", "FurrowsMaxDepth"
%                     "MeanDepthOfFurrows", "FurrowsMeanDepth"
%                     "MeanDensityOfFurrows", "FurrowsDensity"
%                     "XOfZ_extremum", "ExtremeZX"
%                     "YOfZ_extremum", "ExtremeZY"
%                     "Z_extremum", "ExtremeZ"
%                     "MaxPitch", "MaxPitch"
%                     "MinPitch", "MinPitch"
%                     "MaximumPitch", "MaximumPitch"
%                     "Coflatness", "Coflatness"
%                     "Perimeter", "Perimeter"
%                     "AngleOfMinDiameter", "MinDiameterAngle"
%                     "AngleOfMaxDiameter", "MaxDiameterAngle"
%                     "EquivalentDiameter", "EquivalentDiameter"
%                     "MeanDiameter", "MeanDiameter"
%                     "MinDiameter", "MinDiameter"
%                     "MaxDiameter", "MaxDiameter"
%                     "FormFactor", "FormFactor"
%                     "AspectRatio", "AspectRatio"
%                     "Roundness", "Roundness"
%                     "Compactness", "Compactness"
%                     "Orientation", "Orientation"
%                     "Radius_sphere", "SphereRadius"
%                     "LocalHeight", "LocalHeight"
%                     "NumberOfNeighbors", "NumberOfNeighbors"
%                     "NumberOfParticles", "NumberOfParticles"
%                     "Edge_Interior", "MotifType"
%                     "Convexity", "Convexity"
%                     "Z_mean", "MeanZ"
%                     "NumberOfNeighbors", "NumberOfNeighbors"
%                     "ExternalPerimeter", "ExternalPerimeter"
%                     "EquivalentRadius", "EquivalentRadius"
%                     "Solidity", "Solidity"
%                     "XOfZ_maximum", "ZMaxX"
%                     "XOfZ_minimum", "ZMinX"
%                     "XOfGeometricCenter", "GeometricCenterX"
%                     "XOfGravityCenter_material", "GravityCenterMaterialX"
%                     "XOfGravityCenter_void", "GravityCenterVoidX"
%                     "XOfSphereCenter", "SphereCenterX"
%                     "YOfZ_maximum", "ZMaxY"
%                     "YOfZ_minimum", "ZMinY"
%                     "YOfGeometricCenter", "GeometricCenterY"
%                     "YOfGravityCenter_material", "GravityCenterMaterialY"
%                     "YOfGravityCenter_void", "GravityCenterVoidY"
%                     "YOfSphereCenter", "SphereCenterY"
%                     "Z_maximum", "ZMax"
%                     "Z_minimum", "ZMin"
%                     "ZOfSphereCenter", "SphereCenterZ"
%                     "Elongation", "Elongation"
%                     "X_extent", "ExtentX"
%                     "Y_extent", "ExtentY"
%                     "FiberWidth", "FiberWidth"
%                     "FiberLength", "FiberLength"
%                     "SkeletonLength", "SkeletonLength"
%                     "Coverage", "Coverage"
%                     "MaxFeretDiameter", "MaxFeretDiameter"
%                     "MaximumContourHeight", "MaximumContourHeight"
%                     "MaximumDepth", "MaximumDepth"
%                     "MinFeretDiameter", "MinFeretDiameter"
%                     "MinimumContourHeight", "MinimumContourHeight"
%                     "Open_closed", "OpenClosed"
%                     "PerpendicularFeretDiameter", ...
%                                              "PerpendicularFeretDiameter"
%                       ];
% 
%     % Concatenate english subset to the parameter string array look-up
%     % table
%     parameterStr = [parameterStr; parameterStrEN];
% 
% end

end

function str = getUniqueVariableNames(str)
% Add an ID to duplicated strings to make them unique

% Get list of unique strings
uniqueNames = unique(str);

for uniqueName = uniqueNames.'
    % Find indexes of the current unique string
    mask = ismember(str, uniqueName);

    % If the unique string is duplicated
    if sum(mask) > 1
        % Add an ID behind all duplications of the unique string
        newUniqueString = str(mask);
        nDuplicates = numel(str(mask));
        newUniqueString = ...
            newUniqueString + "_" + string(num2str((1:nDuplicates).'));
        str(mask) = newUniqueString;

    end

end

end
