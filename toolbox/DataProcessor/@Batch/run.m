function B = run(B, func, varargin)

for file = B.files.'
    disp(file)
    data = Surface(file);
    output = func(data, varargin{:});

end