function [bits, dataWords, phaseIndices] = demodulate(received, M, mapping, phaseOffsetRad)
%DEMODULATE Coherently detect unit-energy M-PSK symbols.
arguments
    received (:,1) double
    M (1,1) double
    mapping (1,1) string {mustBeMember(mapping,["gray","binary"])} = "gray"
    phaseOffsetRad (1,1) double = NaN
end
psk.validateM(M);
k = round(log2(M));
if isnan(phaseOffsetRad)
    phaseOffsetRad = psk.phaseOffset(M);
end
phase = mod(angle(received) - phaseOffsetRad, 2*pi);
phaseIndices = mod(round(phase*M/(2*pi)), M);
if mapping == "gray"
    dataWords = psk.binaryToGray(phaseIndices);
else
    dataWords = phaseIndices;
end
bits = psk.integersToBits(dataWords, k);
end
