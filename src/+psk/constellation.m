function [points, labels, phaseIndices] = constellation(M, mapping, phaseOffsetRad)
%CONSTELLATION Return ideal M-PSK points and integer bit labels.
arguments
    M (1,1) double
    mapping (1,1) string {mustBeMember(mapping,["gray","binary"])} = "gray"
    phaseOffsetRad (1,1) double = NaN
end
psk.validateM(M);
if isnan(phaseOffsetRad)
    phaseOffsetRad = psk.phaseOffset(M);
end
phaseIndices = (0:M-1).';
points = exp(1j*(phaseOffsetRad + 2*pi*phaseIndices/M));
if mapping == "gray"
    labels = psk.binaryToGray(phaseIndices);
else
    labels = phaseIndices;
end
end
