function idx = argclosest(data, value)

[~, idx] = min(abs(data - value));

end