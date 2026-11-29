function dmin = minDistance(M, energyValue, normalization)
%MINDISTANCE Minimum adjacent M-PSK Euclidean distance.
arguments
    M (1,1) double
    energyValue (1,1) double = 1
    normalization (1,1) string {mustBeMember(normalization,["Es","Eb"])} = "Es"
end
psk.validateM(M);
if normalization == "Es"
    Es = energyValue;
else
    Es = energyValue*log2(M);
end
dmin = 2*sqrt(Es)*sin(pi/M);
end
