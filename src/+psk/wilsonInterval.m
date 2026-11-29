function [low, high] = wilsonInterval(errors, total, confidence)
%WILSONINTERVAL Wilson score interval for a binomial probability.
arguments
    errors (1,1) double
    total (1,1) double
    confidence (1,1) double = 0.95
end
if total <= 0
    low = NaN; high = NaN; return;
end
z = sqrt(2)*erfinv(confidence);
p = errors/total;
denominator = 1 + z^2/total;
centre = (p + z^2/(2*total))/denominator;
half = z*sqrt(p*(1-p)/total + z^2/(4*total^2))/denominator;
low = max(0, centre-half);
high = min(1, centre+half);
end
