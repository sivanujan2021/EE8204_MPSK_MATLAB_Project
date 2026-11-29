function [samples, filtered] = matchedFilterSample(waveform, taps, sps, numberOfSymbols, timingOffsetSamples)
%MATCHEDFILTERSAMPLE Matched filter and sample at the nominal symbol instants.
arguments
    waveform (:,1) double
    taps (:,1) double
    sps (1,1) double
    numberOfSymbols (1,1) double
    timingOffsetSamples (1,1) double = 0
end
filtered = filter(taps, 1, waveform);
totalDelay = numel(taps)-1;
startIndex = totalDelay + 1 + timingOffsetSamples;
if abs(startIndex-round(startIndex)) < 1e-12
    idx = round(startIndex):sps:numel(filtered);
    samples = filtered(idx);
else
    positions = startIndex:sps:numel(filtered);
    samples = interp1((1:numel(filtered)).', filtered, positions.', 'linear', 0);
end
samples = samples(1:min(numberOfSymbols, numel(samples)));
end
