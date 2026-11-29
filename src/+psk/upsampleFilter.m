function waveform = upsampleFilter(symbols, taps, sps)
%UPSAMPLEFILTER Insert zeros and apply the transmit pulse-shaping filter.
up = zeros(numel(symbols)*sps, 1);
up(1:sps:end) = symbols;
waveform = filter(taps, 1, up);
end
