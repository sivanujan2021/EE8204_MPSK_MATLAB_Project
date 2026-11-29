function output = applyFrequencyOffset(input, normalizedOffset, initialPhaseRad)
%APPLYFREQUENCYOFFSET Apply CFO in cycles per symbol.
arguments
    input (:,1) double
    normalizedOffset (1,1) double
    initialPhaseRad (1,1) double = 0
end
n = (0:numel(input)-1).';
output = input .* exp(1j*(initialPhaseRad + 2*pi*normalizedOffset*n));
end
