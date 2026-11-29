function validateM(M)
%VALIDATEM Validate a power-of-two PSK order.
if ~isscalar(M) || M < 2 || M ~= floor(M) || 2^round(log2(M)) ~= M
    error('M must be an integer power of two greater than or equal to 2.');
end
end
