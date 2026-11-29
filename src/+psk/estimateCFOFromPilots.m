function [frequencyHat, phaseHat, fitRMSE] = estimateCFOFromPilots(received, transmitted, pilotIndices)
%ESTIMATECFOFROMPILOTS Fit phase against symbol index using known pilots.
received = received(:);
transmitted = transmitted(:);
pilotIndices = pilotIndices(:);
if numel(pilotIndices) < 2
    error('At least two pilot symbols are required.');
end
ratio = received(pilotIndices) .* conj(transmitted(pilotIndices));
phase = unwrap(angle(ratio));
x = double(pilotIndices - 1);
coeff = polyfit(x, phase, 1);
frequencyHat = coeff(1)/(2*pi);
phaseHat = coeff(2);
residual = phase - polyval(coeff, x);
fitRMSE = sqrt(mean(residual.^2));
end
