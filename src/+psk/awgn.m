function [received, metadata] = awgn(symbols, M, EbN0dB)
%AWGN Add complex baseband Gaussian noise using Es=1 normalization.
variance = psk.noiseVariance(M, EbN0dB);
sigma = sqrt(variance/2);
noise = sigma .* (randn(size(symbols)) + 1j*randn(size(symbols)));
received = symbols + noise;
metadata.noiseVariance = variance;
metadata.measuredNoisePower = mean(abs(noise).^2);
end
