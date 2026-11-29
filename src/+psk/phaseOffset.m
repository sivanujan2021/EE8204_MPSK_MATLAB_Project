function offset = phaseOffset(M)
%PHASEOFFSET Static phase reference used by the project.
psk.validateM(M);
if M == 4
    offset = pi/4;
else
    offset = 0;
end
end
