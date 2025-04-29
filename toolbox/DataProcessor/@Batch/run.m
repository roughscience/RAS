function B = run(B, func, varargin)

ASIO = AutoStudiableIO();

for file = B.files.'
    disp(file)
    data = ASIO.read(file);
    output = func(data, varargin{:});

end