function FS = removeFiles(FS, request)

arguments
    FS FileSystem
    request string
end

FS.files = setdiff(FS.files, FS.search(request));
