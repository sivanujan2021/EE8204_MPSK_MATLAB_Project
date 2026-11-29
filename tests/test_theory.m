function test_theory()
assert(abs(psk.theoryBERAWGN(2,0)-0.0786496035)<1e-8,'BPSK theory incorrect.');
assert(abs(psk.theoryBERAWGN(4,0)-0.0786496035)<1e-8,'QPSK BER equivalence incorrect.');
assert(abs(psk.requiredSNR(2,1e-3)-6.7895)<0.05,'BPSK target SNR incorrect.');
assert(abs(psk.requiredSNR(4,1e-3)-6.7895)<0.05,'QPSK target SNR incorrect.');
end
