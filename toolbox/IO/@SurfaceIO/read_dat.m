function [S, h] = read_dat(filename)
% read_dat - Read data from a Zygo .dat file
%
% Syntax
%
%     [S, h] = SurfaceIO.read_dat(filename)
%
% Description
%
%     read_dat reads a topography file from a Zygo .dat file 
%     and imports data into a Surface instance.
%
% Input arguments
%
%     filename  string
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     S         Surface
%     h         structure
%
% Example 1
%
%     % Read a Zygo .dat file
%     filename = "sandblasting.dat";
%     S = SurfaceIO.read_dat(filename);
%
% See also: Surface, read
%
% References: 
%
%     This file is a modified version of code written by Massimo
%     Galimberti (2010) and Jerome Degallaix (2016)
%     Copyright (c) 2016, Jerome Degallaix
%
%     See also the official articles:
%     Degallaix, Jérôme. “OSCAR: A MATLAB Based Package to Simulate
%     Realistic Optical Cavities." SoftwareX, vol. 12, Elsevier BV,
%     July 2020, p. 100587, doi:10.1016/j.softx.2020.100587
%
%     Degallaix, Jérôme. “OSCAR a Matlab Based Optical FFT Code.”
%     Journal of Physics: Conference Series, vol. 228, IOP Publishing,
%     May 2010, p. 012021, doi:10.1088/1742-6596/228/1/012021.
%
%     See the "read_dat_license.md" file for license notice
%
% Author: R. Guibert
% Date: 31/03/2025

arguments
    filename string {mustBeFile}

end

%% Core Zygo .dat file reading
% Open file to read
fid = fopen(filename, "r");

% Check if file is opened
if fid == -1
    % Raise error if file is not opened
    error("RAS:File:FileCannotBeOpened", ...
          "Unable to open file " + filename + ".");

end

% Create header structure
h = struct;

% Read file header
h.magic_number       = fread(fid, 1,  'int32',   0, 'b');
h.header_format      = fread(fid, 1,  'int16',   0, 'b');
h.header_size        = fread(fid, 1,  'int32',   0, 'b');

% /!\ This is for Durango, who gives a wrong header_size
% header size can be 4096 (newer versions) or 834 (older versions)
if h.header_size ~= 4096
    h.header_size = 834;

end

h.swinfo.type        = fread(fid, 1,  'int16',   0, 'b');
h.swinfo.date        = fread(fid, 30, '*char'         )';
h.swinfo.vers.maj    = fread(fid, 1,  'int16',   0, 'b');
h.swinfo.vers.min    = fread(fid, 1,  'int16',   0, 'b');
h.swinfo.vers.bug    = fread(fid, 1,  'int16',   0, 'b');
h.ac_org_x           = fread(fid, 1,  'int16',   0, 'b');
h.ac_org_y           = fread(fid, 1,  'int16',   0, 'b');
h.ac_width           = fread(fid, 1,  'int16',   0, 'b');
h.ac_height          = fread(fid, 1,  'int16',   0, 'b');
h.ac_n_buckets       = fread(fid, 1,  'int16',   0, 'b');
h.ac_range           = fread(fid, 1,  'int16',   0, 'b');
h.ac_n_bytes         = fread(fid, 1,  'int32',   0, 'b');
h.cn_org_x           = fread(fid, 1,  'int16',   0, 'b');
h.cn_org_y           = fread(fid, 1,  'int16',   0, 'b');
h.cn_width           = fread(fid, 1,  'int16',   0, 'b');
h.cn_height          = fread(fid, 1,  'int16',   0, 'b');
h.cn_n_bytes         = fread(fid, 1,  'int32',   0, 'b');
h.time_stamp         = fread(fid, 1,  'int32',   0, 'b');
h.comment            = fread(fid, 82, '*char'         )';
h.source             = fread(fid, 1,  'int16',   0, 'b');
h.intf_scale_factor  = fread(fid, 1,  'float32', 0, 'b');
h.wavelength_in      = fread(fid, 1,  'float32', 0, 'b');
h.num_aperture       = fread(fid, 1,  'float32', 0, 'b');
h.obliquity_factor   = fread(fid, 1,  'float32', 0, 'b');
h.magnification      = fread(fid, 1,  'float32', 0, 'b');
h.lateral_res        = fread(fid, 1,  'float32', 0, 'b');
h.acq_type           = fread(fid, 1,  'int16',   0, 'b');
h.intens_avg_cnt     = fread(fid, 1,  'int16',   0, 'b');
h.ramp_cal           = fread(fid, 1,  'int16',   0, 'b');
h.sfac_limit         = fread(fid, 1,  'int16',   0, 'b');
h.ramp_gain          = fread(fid, 1,  'int16',   0, 'b');
h.part_thickness     = fread(fid, 1,  'float32', 0, 'b');
h.sw_llc             = fread(fid, 1,  'int16',   0, 'b');
h.target_range       = fread(fid, 1,  'float32', 0, 'b');
h.radCrvMeasureSeq   = fread(fid, 1,  'int16',   0, 'l');
h.min_mod            = fread(fid, 1,  'int32',   0, 'b');
h.min_mod_count      = fread(fid, 1,  'int32',   0, 'b');
h.phase_res          = fread(fid, 1,  'int16',   0, 'b');
h.min_area           = fread(fid, 1,  'int32',   0, 'b');
h.discon_action      = fread(fid, 1,  'int16',   0, 'b');
h.discon_filter      = fread(fid, 1,  'int32',   0, 'b');
h.connect_order      = fread(fid, 1,  'int16',   0, 'b');
h.sign               = fread(fid, 1,  'int16',   0, 'b');
h.camera_width       = fread(fid, 1,  'int16',   0, 'b');
h.camera_height      = fread(fid, 1,  'int16',   0, 'b');
h.sys_type           = fread(fid, 1,  'int16',   0, 'b');
h.sys_board          = fread(fid, 1,  'int16',   0, 'b');
h.sys_serial         = fread(fid, 1,  'int16',   0, 'b');
h.inst_id            = fread(fid, 1,  'int16',   0, 'b');
h.obj_name           = fread(fid, 12, '*char'         )';
h.part_name          = fread(fid, 40, '*char'         )';
h.codev_type         = fread(fid, 1,  'int16',   0, 'b');
h.phase_avg_count    = fread(fid, 1,  'int16',   0, 'b');
h.sub_sys_err        = fread(fid, 1,  'int16',   0, 'b');
                       fread(fid, 16, 'int8'           ); % Not used
h.part_ser_num       = fread(fid, 40, '*char'         )';
h.refractive_index   = fread(fid, 1,  'float32', 0, 'b');
h.rem_tilt_bias      = fread(fid, 1,  'int16',   0, 'b');
h.rem_fringes        = fread(fid, 1,  'int16',   0, 'b');
h.max_area           = fread(fid, 1,  'int32',   0, 'b');
h.setup_type         = fread(fid, 1,  'int16',   0, 'b');
h.wrapped            = fread(fid, 1,  'int16',   0, 'b');
h.pre_connect_filer  = fread(fid, 1,  'float32', 0, 'b');
h.wavelength_in_2    = fread(fid, 1,  'float32', 0, 'b');
h.wavelength_fold    = fread(fid, 1,  'int16',   0, 'b');
h.wavelength_in_1    = fread(fid, 1,  'float32', 0, 'b');
h.wavelength_in_3    = fread(fid, 1,  'float32', 0, 'b');
h.wavelength_in_4    = fread(fid, 1,  'float32', 0, 'b');
h.wavelen_select     = fread(fid, 8,  '*char'         )';
h.fda_res            = fread(fid, 1,  'int16',   0, 'b');
h.scan_descr         = fread(fid, 20, '*char'         )';
h.n_fiducials        = fread(fid, 1,  'int16',   0, 'b');
h.fiducials          = fread(fid, 14, 'float32', 0, 'b');
h.pixel_width        = fread(fid, 1,  'float32', 0, 'b');
h.pixel_height       = fread(fid, 1,  'float32', 0, 'b');
h.exit_pupil_diam    = fread(fid, 1,  'float32', 0, 'b');
h.light_level_pct    = fread(fid, 1,  'float32', 0, 'b');
h.coords_state       = fread(fid, 1,  'int32',   0, 'l');
h.coords.x_pos       = fread(fid, 1,  'float32', 0, 'l');
h.coords.y_pos       = fread(fid, 1,  'float32', 0, 'l');
h.coords.z_pos       = fread(fid, 1,  'float32', 0, 'l');
h.coords.x_rot       = fread(fid, 1,  'float32', 0, 'l');
h.coords.y_rot       = fread(fid, 1,  'float32', 0, 'l');
h.coords.z_rot       = fread(fid, 1,  'float32', 0, 'l');
h.coherence_mode     = fread(fid, 1,  'int16',   0, 'l');
h.surface_filter     = fread(fid, 1,  'int16',   0, 'l');
h.sys_err_file_name  = fread(fid, 28, '*char'         )';
h.zoom_descr         = fread(fid, 8,  '*char'         )';
h.alpha_part         = fread(fid, 1,  'float32', 0, 'l');
h.beta_part          = fread(fid, 1,  'float32', 0, 'l');
h.dist_part          = fread(fid, 1,  'float32', 0, 'l');
h.cam_split_loc_x    = fread(fid, 1,  'int16',   0, 'l');
h.cam_split_loc_y    = fread(fid, 1,  'int16',   0, 'l');
h.cam_split_trans_x  = fread(fid, 1,  'int16',   0, 'l');
h.cam_split_trans_y  = fread(fid, 1,  'int16',   0, 'l');
h.material_a         = fread(fid, 24, '*char'         )';
h.material_b         = fread(fid, 24, '*char'         )';
h.cam_split_unused   = fread(fid, 1,  'int16',   0, 'l');
                       fread(fid, 1,  'int16',   0, 'l'); % Not used
h.dmi_ctr_x          = fread(fid, 1,  'float32', 0, 'l');
h.dmi_ctr_y          = fread(fid, 1,  'float32', 0, 'l');
h.sph_dist_corr      = fread(fid, 1,  'int16',   0, 'l');
                       fread(fid, 1,  'int16',   0, 'l'); % Not used
h.sph_dist_part_na   = fread(fid, 1,  'float32', 0, 'l');
h.sph_dist_part_radius=fread(fid, 1,  'float32', 0, 'l');
h.sph_dist_cal_na    = fread(fid, 1,  'float32', 0, 'l');
h.sph_dist_cal_radius= fread(fid, 1,  'float32', 0, 'l');
h.surface_type       = fread(fid, 1,  'int16',   0, 'l');
h.ac_surface_type    = fread(fid, 1,  'int16',   0, 'l');
h.zPosition          = fread(fid, 1,  'float32', 0, 'l');
h.powerMultiplier    = fread(fid, 1,  'float32', 0, 'l');
h.focusMultiplier    = fread(fid, 1,  'float32', 0, 'l');
h.radCrvFocusCalFactor=fread(fid, 1,  'float32', 0, 'l');
h.radCrvPowerCalFactor=fread(fid, 1,  'float32', 0, 'l');
h.ftp_left_pos       = fread(fid, 1,  'float32', 0, 'l');
h.ftp_right_pos      = fread(fid, 1,  'float32', 0, 'l');
h.ftp_pitch_pos      = fread(fid, 1,  'float32', 0, 'l');
h.ftp_roll_pos       = fread(fid, 1,  'float32', 0, 'l');
h.min_mod_pct        = fread(fid, 1,  'float32', 0, 'l');
h.max_inten          = fread(fid, 1,  'int32',   0, 'l');
h.ring_of_fire       = fread(fid, 1,  'int16',   0, 'l');
                       fread(fid, 1,  'int8',    0, 'l'); % Not used
h.rc_orientation     = fread(fid, 1,  '*char'         )';
h.rc_distance        = fread(fid, 1,  'float32', 0, 'l');
h.rc_angle           = fread(fid, 1,  'float32', 0, 'l');
h.rc_diameter        = fread(fid, 1,  'float32', 0, 'l');
h.rem_fringes_mode   = fread(fid, 1,  'int16',   0, 'b');
                       fread(fid, 1,  'int8'           ); % not used
h.ftpsi_phase_res    = fread(fid, 1,  'int8'           );
h.frames_acquired    = fread(fid, 1,  'int16',   0, 'l');
h.cavity_type        = fread(fid, 1,  'int16',   0, 'l');
h.cam_frame_rate     = fread(fid, 1,  'float32', 0, 'l');
h.tune_range         = fread(fid, 1,  'float32', 0, 'l');
h.cal_pix_loc_x      = fread(fid, 1,  'int16',   0, 'l');
h.cal_pix_loc_y      = fread(fid, 1,  'int16',   0, 'l');
h.n_tst_cal_pts      = fread(fid, 1,  'int16',   0, 'l');
h.n_ref_cal_pts      = fread(fid, 1,  'int16',   0, 'l');
h.tst_cal_pts        = fread(fid, 4,  'float32', 0, 'l');
h.ref_cal_pts        = fread(fid, 4,  'float32', 0, 'l');
h.tst_cal_pix_opd    = fread(fid, 1,  'float32', 0, 'l');
h.ref_cal_pix_opd    = fread(fid, 1,  'float32', 0, 'l');
h.flash_phase_cd_mask =fread(fid, 1,  'float32', 0, 'l');
h.flash_phase_alias_ma=fread(fid, 1,  'float32', 0, 'l');
h.flash_ogase_filter = fread(fid, 1,  'float32', 0, 'l');
h.scan_direction     = fread(fid, 1,  'int8'           );
                       fread(fid, 3,  'int8'           ); % Bot used
h.ftpsi_res_factor   = fread(fid, 1,  'int32',   0, 'l');
                       fread(fid, 16, 'int8'           ); % Bot used

% For MetroPro versions < 8.1.1 the header size is 834 bytes
% for higher versions the header size is 4096 bytes
fseek(fid, h.header_size, -1);
if h.swinfo.vers.maj <= 8 && h.swinfo.vers.min <= 1 ...
        && h.swinfo.vers.bug < 1
    fseek(fid, 834, -1);

else                    
    fseek(fid, 4096, -1);

end

% Process intensity data
BAD = 65535;
ndata = h.ac_width * h.ac_height * h.ac_n_buckets;
h.IntensityData = [];

if ndata>0
    [tmp, count] = fread(fid, ndata, 'uint16', 0, 'b');

    if count<ndata
        fclose(fid);
        error("RAS:File:CorruptedFile", ...
              "The file " + filename + " is corrupted " ...
            + "regarding intensity data.");

    end
    
    h.IntensityData = reshape(tmp, h.ac_width, h.ac_height, ...
                                   h.ac_n_buckets);
    idx = h.IntensityData >= BAD;
    h.IntensityData(idx) = NaN;

end

% Process phase data
BAD = 2147183640;
ndata = h.cn_width * h.cn_height;
h.PhaseData = [];

if ndata>0
    [tmp, count] = fread(fid, ndata, 'int32', 0, 'b');
    if count<ndata
        fclose(fid);
        error("RAS:File:CorruptedFile", ...
              "The file " + filename + " is corrupted " ...
              + "regarding phase data.");

    end
    
    h.PhaseData = reshape(tmp, h.cn_width, h.cn_height);
    idx = h.PhaseData >= BAD;
    h.PhaseData(idx) = NaN;

end

fclose(fid);

%% Process maps

% Scale PhaseData
switch h.phase_res
    case 0
        res = 4096;

    case 1
        res = 32768;

    case 2
        res = 131072;

    otherwise
        res = 1;
        
end
        
% Convert phase data in waves
phasemap = h.PhaseData * h.intf_scale_factor ...
    * h.obliquity_factor / res;

% Convert phase data in meters
phasemap = phasemap * h.wavelength_in;

phasemap = rot90(phasemap,1);
phasemap = flipud(phasemap);

dx = h.lateral_res;

% Process intensity data (if present)
if ~isempty(h.IntensityData)
    buckets = zeros(size(h.IntensityData,2), ...
        size(h.IntensityData,1), ...
        size(h.IntensityData,3));

    for k=1:size(h.IntensityData,3)
        buckets(:,:,k) = rot90(h.IntensityData(:,:,k), 1);
        buckets(:,:,k) = flipud(buckets(:,:,k) );

    end

end

% Rotate and flip maps
intensityMap = h.IntensityData;
intensityMap = rot90(intensityMap, 1);
intensityMap = flipud(intensityMap);

phaseMap = h.PhaseData;
phaseMap = rot90(phaseMap, 1);
phaseMap = flipud(phaseMap);

% Create empty Surface instance
S = Surface();

% Fill Surface instance with header and data
[~, filename] = fileparts(filename);
S.File = string(filename);
S.Nx = h.ac_width;
S.x0 = h.ac_org_x .* 1E6;
S.dx = h.lateral_res .* 1E6;
S.xUnit = "µm";
S.Ny = h.ac_height;
S.y0 = h.ac_org_y .* 1E6;
S.dy = h.lateral_res .* 1E6;
S.yUnit = "µm";
S.dz = h.intf_scale_factor ...
    * h.obliquity_factor / res * h.wavelength_in .* 1E6;
S.Z = phasemap .* 1E6;
S.zUnit = "µm";
