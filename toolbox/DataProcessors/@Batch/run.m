function B = run(B, func, varargin)
% run - Apply function to each element imported from files listed in a
% Batch instance
%
% Syntax
%
%     B = run(B, func, varargin)
%
% Description
%
%     run imports files and applies a function to all element in a Batch
%     instance
%
% Input arguments
%
%     B     Batch instance
%     func  Function to apply
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     B     Batch instance (Batch)
%
% Example 1
%
%     % Apply removeform to a Batch instance
%     B = Batch("*.sur");
%     f = @(x) x.removeform(3);
%     B = B.run(f);
%
% See also: Series, Surface, Profile
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 29/04/2025

% Initialize an AutoStudiable instance
ASIO = AutoStudiableIO();

% Determine number of files to process
nFiles = numel(B.files);

% Loop through files to process
for ii = 1:nFiles
    % Display message to follow processing state
    filename = B.files(ii);
    disp("Processing file " + ii + "/" + nFiles + ": " + filename + "...");

    % Read data from file
    data = ASIO.read(filename);

    % Apply function to the imported data
    func(data, varargin{:});

end

% Display message to follow end of the batch process
disp("Batch process complete.");