function test_mapping()
for M=[2 4 8 16]
    k=log2(M);
    labels=psk.grayLabels(M);
    for i=1:M
        d=bitxor(uint64(labels(i)),uint64(labels(mod(i,M)+1)));
        assert(sum(bitget(d,1:k))==1,'Gray labels are not cyclic-adjacent.');
    end
    bits=randi([0 1],M*k*10,1);
    tx=psk.modulate(bits,M,"gray");
    rxBits=psk.demodulate(tx,M,"gray");
    assert(isequal(bits,rxBits),'Modulator/demodulator round trip failed.');
end
end
