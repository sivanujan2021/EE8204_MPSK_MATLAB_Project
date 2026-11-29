function values = bitsToIntegers(bits, k)
%BITSTOINTEGERS Convert a column bit stream into k-bit integer words.
bits = double(bits(:));
if mod(numel(bits), k) ~= 0
    error('Bit count must be divisible by k.');
end
groups = reshape(bits, k, []).';
weights = 2.^(k-1:-1:0).';
values = groups * weights;
end
