function [symbols, dataWords, phaseIndices] = modulate(bits, M, mapping, phaseOffsetRad)
%MODULATE Map bits to unit-average-energy coherent M-PSK symbols.
arguments
    bits (:,1) double
    M (1,1) double
    mapping (1,1) string {mustBeMember(mapping,["gray","binary"])} = "gray"
    phaseOffsetRad (1,1) double = NaN
end
psk.validateM(M);
k = round(log2(M));
dataWords = psk.bitsToIntegers(bits, k);
if mapping == "gray"
    phaseIndices = psk.grayToBinary(dataWords);
else
    phaseIndices = dataWords;
end
if isnan(phaseOffsetRad)
    phaseOffsetRad = psk.phaseOffset(M);
end
phases = phaseOffsetRad + 2*pi*phaseIndices/M;
symbols = exp(1j*phases);
symbols = symbols(:);
end
