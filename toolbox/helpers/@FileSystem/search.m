function filenames = search(FS, request)

arguments
    FS FileSystem
    request string
end

dirResults = dir(request);
filenames = string({dirResults.name}).';
isdir = cell2mat({dirResults.isdir}.');

if FS.fullPath
    directory = string({dirResults.folder}).';
    filenames = fullfile(directory, filenames);
end

filenames = filenames(~isdir);