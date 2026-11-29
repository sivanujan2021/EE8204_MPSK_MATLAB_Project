function test_rrc()
for alpha=[0 0.25 0.5 1]
    h=psk.rrcTaps(alpha,8,8);
    assert(abs(sum(h.^2)-1)<1e-12,'RRC energy normalization failed.');
    assert(max(abs(h-flipud(h)))<1e-10,'RRC taps are not symmetric.');
end
end
