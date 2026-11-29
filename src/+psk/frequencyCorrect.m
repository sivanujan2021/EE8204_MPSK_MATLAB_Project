function output = frequencyCorrect(input, normalizedOffset, phaseRad)
%FREQUENCYCORRECT Remove estimated CFO and initial phase.
arguments
    input (:,1) double
    normalizedOffset (1,1) double
    phaseRad (1,1) double = 0
end
n = (0:numel(input)-1).';
output = input .* exp(-1j*(phaseRad + 2*pi*normalizedOffset*n));
end
