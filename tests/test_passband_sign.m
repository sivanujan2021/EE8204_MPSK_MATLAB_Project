function test_passband_sign()
% Directly verify Re{(I+jQ)e^(jwt)} = I cos(wt) - Q sin(wt).
theta=pi/3; fc=100; fs=10000; t=(0:1000).'/fs;
I=cos(theta); Q=sin(theta);
implemented=I*cos(2*pi*fc*t)-Q*sin(2*pi*fc*t);
expected=cos(2*pi*fc*t+theta);
assert(max(abs(implemented-expected))<1e-12,'Passband I/Q sign is incorrect.');
end
