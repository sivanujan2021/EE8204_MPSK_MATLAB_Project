function output = applyPhaseOffset(input, phaseDeg)
%APPLYPHASEOFFSET Apply a constant carrier phase error.
output = input .* exp(1j*deg2rad(phaseDeg));
end
