function snrDb = requiredSNR(M, targetBER, searchGrid)
%REQUIREDSNR Interpolate the theoretical Eb/N0 needed for a target BER.
arguments
    M (1,1) double
    targetBER (1,1) double
    searchGrid double = -5:0.01:30
end
ber = psk.theoryBERAWGN(M, searchGrid);
if targetBER > max(ber) || targetBER < min(ber)
    snrDb = NaN;
    return;
end
[berUnique, idx] = unique(ber, 'stable');
gridUnique = searchGrid(idx);
snrDb = interp1(log10(fliplr(berUnique)), fliplr(gridUnique), log10(targetBER), 'linear');
end
