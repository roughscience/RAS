function FS = addFiles(FS, request)

arguments
    FS FileSystem
    request string
end

FS.files = [FS.files; FS.search(request)];
FS.files = unique(FS.files);