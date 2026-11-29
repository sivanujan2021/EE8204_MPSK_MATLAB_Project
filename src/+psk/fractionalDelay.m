function delayed = fractionalDelay(signal, delaySamples)
%FRACTIONALDELAY Apply a fractional delay by linear interpolation.
signal = signal(:);
n = (1:numel(signal)).';
query = n - delaySamples;
delayed = interp1(n, signal, query, 'linear', 0);
end
