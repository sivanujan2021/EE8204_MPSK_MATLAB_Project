function variance = noiseVariance(M, EbN0dB)
%NOISEVARIANCE Complex AWGN variance E[|n|^2] for Es=1.
psk.validateM(M);
k = log2(M);
gammaB = 10.^(EbN0dB/10);
variance = 1 ./ (k .* gammaB);
end
