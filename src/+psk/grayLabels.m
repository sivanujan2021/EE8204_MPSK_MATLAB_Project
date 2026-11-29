function labels = grayLabels(M)
%GRAYLABELS Cyclic reflected Gray labels around the PSK circle.
psk.validateM(M);
labels = psk.binaryToGray((0:M-1).');
end
