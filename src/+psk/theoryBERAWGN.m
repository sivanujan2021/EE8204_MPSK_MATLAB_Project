function ber = theoryBERAWGN(M, EbN0dB)
%THEORYBERAWGN Gray-coded coherent M-PSK BER.
% BPSK and QPSK expressions are exact. M>4 uses the standard
% nearest-neighbour approximation used in the lecture notes.
psk.validateM(M);
gammaB = 10.^(EbN0dB/10);
k = log2(M);
if M == 2 || M == 4
    ber = psk.qfuncLocal(sqrt(2*gammaB));
else
    ber = (2/k) .* psk.qfuncLocal(sqrt(2*k*gammaB).*sin(pi/M));
end
end
