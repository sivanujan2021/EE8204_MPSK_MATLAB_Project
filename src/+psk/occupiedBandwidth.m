function bandwidth = occupiedBandwidth(waveform, sampleRate, fraction)
%OCCUPIEDBANDWIDTH Symmetric occupied bandwidth containing a power fraction.
arguments
    waveform (:,1) double
    sampleRate (1,1) double
    fraction (1,1) double = 0.99
end
[f, p] = psk.psdEstimate(waveform, sampleRate);
p = max(real(p),0);
c = cumsum(p);
if c(end) == 0
    bandwidth = 0; return;
end
c = c/c(end);
lowerTarget = (1-fraction)/2;
upperTarget = 1-lowerTarget;
lo = find(c >= lowerTarget, 1, 'first');
hi = find(c >= upperTarget, 1, 'first');
bandwidth = f(hi)-f(lo);
end
