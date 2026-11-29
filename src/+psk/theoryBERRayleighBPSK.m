function ber = theoryBERRayleighBPSK(EbN0dB)
%THEORYBERRAYLEIGHBPSK Exact coherent BPSK BER in flat Rayleigh fading.
gammaB = 10.^(EbN0dB/10);
ber = 0.5 .* (1 - sqrt(gammaB ./ (1 + gammaB)));
end
