function binary = grayToBinary(gray)
%GRAYTOBINARY Convert reflected Gray integers to binary integers.
g = uint64(gray);
b = g;
shifted = bitshift(g, -1);
while any(shifted(:) ~= 0)
    b = bitxor(b, shifted);
    shifted = bitshift(shifted, -1);
end
binary = double(b);
end
