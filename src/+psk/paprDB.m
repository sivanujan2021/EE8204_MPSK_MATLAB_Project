function value = paprDB(waveform)
%PAPRDB Peak-to-average power ratio in decibels.
power = abs(waveform).^2;
value = 10*log10(max(power)/mean(power));
end
