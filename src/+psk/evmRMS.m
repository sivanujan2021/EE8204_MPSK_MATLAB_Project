function value = evmRMS(reference, received)
%EVMRMS Root-mean-square error-vector magnitude.
n = min(numel(reference), numel(received));
reference = reference(1:n);
received = received(1:n);
denominator = sum(abs(reference).^2);
if denominator == 0
    value = NaN;
else
    value = sqrt(sum(abs(received-reference).^2)/denominator);
end
end
