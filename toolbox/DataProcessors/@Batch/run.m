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
%     run imports files and applies a function to all elements in a Batch
%     instance.
%
% Input arguments
%
%     B     Batch
%     func  function_handle Function to apply to all elements in a Batch
%                           instance
%
% Parameter name/value pairs   {default}
% 
%     None
%  
% Output
%
%     B     Batch
%
% Example 1
%
%     % Apply operations on files listed in a Batch instance
%     fileRequest = "abrasion*.sur";
%     B = Batch(fileRequest);
%     batchFunction = @(x) x.removeForm(3).fill().removeForm(3).write();
%     B.run(batchFunction);
%
% See also: Series, Surface, Profile
%
% References: 
%
%     None
%
% Author: R. Guibert
% Date: 29/04/2025

% Determine number of files to process
nFiles = numel(B.files);

% Loop through files to process
for ii = 1:nFiles
    % Display message to follow processing state
    filename = B.files(ii);
    disp("Processing file " + ii + "/" + nFiles + ": " + filename + "...");

    % Read data from file
    data = AutoStudiableIO.read(filename);

    % Apply function to the imported data
    func(data, varargin{:});

end

% Display message to follow end of the batch process
disp("Batch process complete.");