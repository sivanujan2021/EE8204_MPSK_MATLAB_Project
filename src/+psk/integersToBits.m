function bits = integersToBits(values, k)
%INTEGERSTOBITS Convert integer words into a column bit stream.
values = uint64(values(:));
positions = k:-1:1;
groups = zeros(numel(values), k);
for i = 1:k
    groups(:,i) = bitget(values, positions(i));
end
bits = reshape(groups.', [], 1);
end
