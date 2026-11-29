function h = rrcTaps(rolloff, sps, spanSymbols)
%RRCTAPS Unit-energy root-raised-cosine FIR impulse response.
if rolloff < 0 || rolloff > 1
    error('rolloff must be between 0 and 1.');
end
if sps < 2 || spanSymbols < 1
    error('Invalid samples-per-symbol or span.');
end
n = spanSymbols*sps;
t = (-n/2:n/2)/sps;
beta = rolloff;
h = zeros(size(t));
if beta == 0
    h = sinc(t);
else
    for i = 1:numel(t)
        ti = t(i);
        if abs(ti) < 1e-12
            h(i) = 1 + beta*(4/pi - 1);
        elseif abs(abs(ti) - 1/(4*beta)) < 1e-10
            h(i) = beta/sqrt(2) * ((1+2/pi)*sin(pi/(4*beta)) + ...
                (1-2/pi)*cos(pi/(4*beta)));
        else
            numerator = sin(pi*ti*(1-beta)) + 4*beta*ti*cos(pi*ti*(1+beta));
            denominator = pi*ti*(1-(4*beta*ti)^2);
            h(i) = numerator/denominator;
        end
    end
end
h = h/sqrt(sum(h.^2));
h = h(:);
end
