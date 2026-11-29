function [received, metadata] = rician(symbols, M, EbN0dB, KdB, equalize)
%RICIAN Flat memoryless Rician channel with optional perfect equalization.
arguments
    symbols (:,1) double
    M (1,1) double
    EbN0dB (1,1) double
    KdB (1,1) double = 6
    equalize (1,1) logical = true
end
K = 10^(KdB/10);
los = sqrt(K/(K+1));
scatter = sqrt(1/(K+1)) .* (randn(size(symbols)) + 1j*randn(size(symbols))) / sqrt(2);
h = los + scatter;
variance = psk.noiseVariance(M, EbN0dB);
noise = sqrt(variance/2) .* (randn(size(symbols)) + 1j*randn(size(symbols)));
y = h .* symbols + noise;
if equalize
    hSafe = h;
    hSafe(abs(hSafe) < 1e-10) = 1e-10;
    received = y ./ hSafe;
else
    received = y;
end
metadata.KdB = KdB;
metadata.meanChannelPower = mean(abs(h).^2);
end
