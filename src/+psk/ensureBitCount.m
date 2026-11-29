function count = ensureBitCount(requested, M)
%ENSUREBITCOUNT Round down to a whole number of M-PSK symbols.
k = round(log2(M));
count = floor(requested/k)*k;
end
