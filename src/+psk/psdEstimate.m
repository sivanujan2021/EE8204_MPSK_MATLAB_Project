function [frequency, psd] = psdEstimate(waveform, sampleRate, nfft)
%PSDESTIMATE Two-sided windowed periodogram without toolbox dependencies.
arguments
    waveform (:,1) double
    sampleRate (1,1) double
    nfft (1,1) double = 0
end
N = numel(waveform);
if nfft <= 0
    nfft = 2^nextpow2(max(N,1024));
end
n = (0:N-1).';
if N > 1
    window = 0.5 - 0.5*cos(2*pi*n/(N-1));
else
    window = 1;
end
x = waveform .* window;
X = fftshift(fft(x, nfft));
psd = abs(X).^2/(sampleRate*sum(window.^2));
frequency = ((-nfft/2):(nfft/2-1)).' * (sampleRate/nfft);
end
