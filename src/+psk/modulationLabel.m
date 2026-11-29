function label = modulationLabel(M)
%MODULATIONLABEL Human-readable modulation name.
if M == 2
    label = "BPSK";
elseif M == 4
    label = "QPSK";
else
    label = string(M) + "-PSK";
end
end
