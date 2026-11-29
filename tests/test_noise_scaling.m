function test_noise_scaling()
rng(1);
for M=[2 4 8 16]
    tx=ones(2e5,1);
    [rx,meta]=psk.awgn(tx,M,7);
    measured=mean(abs(rx-tx).^2);
    assert(abs(measured-meta.noiseVariance)/meta.noiseVariance<0.03,'AWGN variance mismatch.');
end
end
