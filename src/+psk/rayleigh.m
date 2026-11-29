function [received, metadata] = rayleigh(symbols, M, EbN0dB, equalize)
%RAYLEIGH Flat memoryless Rayleigh channel with optional perfect equalization.
arguments
    symbols (:,1) double
    M (1,1) double
    EbN0dB (1,1) double
    equalize (1,1) logical = true
end
variance = psk.noiseVariance(M, EbN0dB);
h = (randn(size(symbols)) + 1j*randn(size(symbols))) / sqrt(2);
noise = sqrt(variance/2) .* (randn(size(symbols)) + 1j*randn(size(symbols)));
y = h .* symbols + noise;
if equalize
    hSafe = h;
    hSafe(abs(hSafe) < 1e-10) = 1e-10;
    received = y ./ hSafe;
else
    received = y;
end
metadata.noiseVariance = variance;
metadata.meanChannelPower = mean(abs(h).^2);
metadata.deepFadeFraction = mean(abs(h) < 0.1);
metadata.channel = h;
end
