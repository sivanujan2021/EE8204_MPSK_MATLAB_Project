function output = passbandWaveform(bits, M, mapping, bitRate, carrierFrequency, sampleRate)
%PASSBANDWAVEFORM Generate a real M-PSK passband waveform.
% Uses s(t) = I(t)cos(2*pi*fc*t) - Q(t)sin(2*pi*fc*t).
[symbols, words] = psk.modulate(bits, M, mapping);
k = round(log2(M));
symbolRate = bitRate/k;
sps = max(4, round(sampleRate/symbolRate));
iData = repelem(real(symbols), sps);
qData = repelem(imag(symbols), sps);
t = (0:numel(iData)-1).'/sampleRate;
carrierI = cos(2*pi*carrierFrequency*t);
carrierQ = -sin(2*pi*carrierFrequency*t);
passband = iData.*carrierI + qData.*carrierQ;
output.time = t;
output.passband = passband;
output.iData = iData;
output.qData = qData;
output.carrierI = carrierI;
output.carrierQ = carrierQ;
output.symbols = symbols;
output.words = words;
output.sps = sps;
output.symbolRate = symbolRate;
end
