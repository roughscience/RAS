function [S, h] = read_opd(filename, options)
% read_opd - Read data from a Bruker .opd file
%
% Syntax
%
%     [S, h] = SurfaceIO.read_opd(filename, options)
%
% Description
%
%     read_opd reads a topography file from a Bruker .opd file 
%     and imports data into a Surface instance.
%
% Input arguments
%
%     filename          string
%
% Parameter name/value pairs   {default}
% 
%     badPixelValue     double {NaN}
%     scaleByWavelength logical {true};
%  
% Output
%
%     S                 Surface
%     h                 structure
%
% Example 1
%
%     % Read a Bruker .opd file
%     filename = "sandblasting.opd"
%     S = SurfaceIO.read_opd(filename);
%
% See also: Surface, read
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 17/05/2025

arguments
    filename string {mustBeFile}
    options.badPixelValue = NaN;
    options.scaleByWavelength = true;

end

%% Core .opd file reading
% Open file
fid = fopen(filename, "rb", "ieee-le");

% Read signature
h.signature = fread(fid, 2, "char");

% Read directory
blockSize = 24;
BPF = 1e+38;
directory = readblock(fid);

if ~strcmp(directory.name, 'Directory')
    error("Unable to read Directory entry");
    
end

% Compute number of directory entries
nBlocks = directory.length/blockSize;

% Initialize useful values
counter = 1;
mult_offset = 0;
offet = 0;

% Read all directory entries
for ii = 1:nBlocks - 1
    blocks(ii) = readblock(fid);
    if blocks(ii).length > 0
        counter = counter + 1;
        
    end
    
end

% Initialize useful values
phaseSize = 4;
h.mult = 1;

% Read data from blocks
for ii = 1:nBlocks - 1
    if ~(blocks(ii).length > 0)
        continue;

    end
    
    switch blocks(ii).name
        % If data are arrays, get arrays
        case {'RAW DATA'; 'RAW_DATA'; 'Raw'; 'SAMPLE_DATA'; 'OPD'}
            % Get number of rows and columns
            rows = fread(fid, 1, "short");
            columns = fread(fid, 1, "short");
            
            % Get precision
            [precision, phaseSize] = getprecision(fid);

            % To be reworked
            % % If array is large, wait for optimized method
            % if rows * columns > 1E6
            %     fIdx = ftell(fid);
            %     rows1 = rows;
            %     cols1 = columns;
            %     prec1 = precision;
            % 
            % % Else, read all data in the current array directly
            % else
            tempArray = fread(fid, [columns rows], precision);
            fIdx = 0;
            % end
        
        % If data are metadata "Wavelength", get value
        case 'Wavelength'
            h.wavelength = fread(fid, 1, "float");
        
        % If data are metadata "Mult", get value
        case 'Mult'
            h.mult = fread(fid, 1, "short");
            
        % If data are metadata "Aspect", get value
        case 'Aspect'
            h.aspect = fread(fid, 1, "float");
            
        % If data are metadata "Pixel_size", get value
        case 'Pixel_size'
            h.pixelSize = fread(fid, 1, "float");
           
        % Else, skip block reading
        otherwise
            switch blocks(ii).type
                case 12 % long
                    fseek(fid, blocks(ii).length, "cof");
                    
                case 8 % double
                    fseek(fid, blocks(ii).length, "cof");
                    
                case 7 % float
                    fseek(fid, blocks(ii).length, "cof");
                    
                case 6 % short
                    fseek(fid, blocks(ii).length, "cof");
                    
                case 5 % string
                    fseek(fid, blocks(ii).length, "cof");
                    
                case 3
                    rows = fread(fid, 1, "short");
                    columns = fread(fid, 1, "short");
                    elementSize = fread(fid, 1, "short");
                    
                    fseek(fid, rows .* columns .* elementSize, "cof");
                    
                otherwise
                    fseek(fid, blocks(ii).length, "cof");
                    
            end
            
    end
    
end
    
% Get scale
if options.scaleByWavelength
    scale = h.wavelength / h.mult;
    
else
    scale = 1 ./ h.mult;
    
end

% Adjust bad value used for data array
if phaseSize == 2
    badValue = 32766;
    
else
    badValue = BPF;
    
end

% To be reworked
% % If optimize method is asked
% if fIdx > 0
%     if fseek(fid, fIdx, "bof") == 0
%         % Preallocate array
%         array = ones(cols1, rows1) .* options.badPixelValue;
%         for ii = 1:rows1
%             % Get arrayvalue line by line
%             col = flipud(fread(fid, [cols1 1], prec1));
% 
%             % Scale accepted value in array
%             idxGoodValues = col < badValue;
%             array(idxGoodValues, ii) = col(idxGoodValues) * scale;
% 
%         end
% 
%     end
% 
% else
% Scale accepted value in array
idxGoodValues = tempArray < badValue;
tempArray(idxGoodValues) = tempArray(idxGoodValues) * scale;
tempArray(~idxGoodValues) = options.badPixelValue;
array = flipud(tempArray);
    
% end

% Close file
fclose(fid);

% Create Surface instance
S = Surface();

% Fill Surface instance with header and data
[~, filename] = fileparts(filename);
arraySize = size(array);
h.pixelSize = h.pixelSize * 1E3;
S.File = filename;
S.Nx = arraySize(2);
S.x0 = 0;
S.dx = h.pixelSize;
S.Xunit = "µm";
S.Ny = arraySize(1);
S.y0 = 0;
S.dy = h.aspect * h.pixelSize;
S.Yunit = "µm";
S.Z = array;
S.Z = 1E-3 * array;
S.dz = (max(S.Z, [], 'all', 'omitnan') ...
        - min(S.Z, [], 'all', 'omitnan')) ...
        ./ 16000;
S.Zunit = "µm";
S.NMPpercent = 100 .* sum(isnan(S.Z), 'all') ./ (S.Ny .* S.Nx);

end

%% Helper functions
function block = readblock(fid)
% Read a block from a Bruker .opd file
block.name = fread(fid, 16, "char");
block.name = deblank(char(block.name'));
block.type = fread(fid, 1, "short");
block.length = fread(fid, 1, "long");
block.attr = fread(fid, 1, "ushort");

end

function [precision, elementSize] = getprecision(fid)
% Get precision and element size of the next bytes of the binary file
elementSize = fread(fid, 1, "short");

if elementSize == 4
    precision = "float";

elseif elementSize == 2
    precision = "short";

else
    precision = "char";

end

end