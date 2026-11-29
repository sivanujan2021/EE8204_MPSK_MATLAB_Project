function gray = binaryToGray(value)
%BINARYTOGRAY Convert non-negative binary integers to Gray integers.
value = uint64(value);
gray = double(bitxor(value, bitshift(value, -1)));
end
