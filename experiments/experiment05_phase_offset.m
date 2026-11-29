function experiment05_phase_offset(cfg)
%EXPERIMENT05_PHASE_OFFSET Fair phase error normalized by half decision angle.
rng(cfg.randomSeed+5);
rows = table();
for M = cfg.MValues
    nBits = psk.ensureBitCount(cfg.phaseBits,M);
    bits = randi([0 1],nBits,1);
    [tx,txWords] = psk.modulate(bits,M,cfg.mapping);
    for rho = cfg.phaseRho
        phaseDeg = rho*(180/M);
        impaired = psk.applyPhaseOffset(tx,phaseDeg);
        rx = psk.awgn(impaired,M,cfg.phaseEbN0dB);
        [rxBits,rxWords] = psk.demodulate(rx,M,cfg.mapping);
        met = psk.berSer(bits,rxBits,txWords,rxWords);
        rows = [rows;table(M,psk.modulationLabel(M),rho,phaseDeg,met.ber,met.ser, ...
            'VariableNames',{'M','Scheme','NormalizedPhaseErrorRho','PhaseOffsetDeg','BER','SER'})]; %#ok<AGROW>
    end
end
writetable(rows,fullfile(cfg.csvDir,'05_phase_offset.csv'));
fig = figure('Name','Phase offset','Color','w'); hold on;
for M=cfg.MValues
    sub=rows(rows.M==M,:);
    semilogy(sub.NormalizedPhaseErrorRho,max(sub.BER,1/cfg.phaseBits),'o-','LineWidth',1.4,'DisplayName',psk.modulationLabel(M));
end
xline(1,'--','Half decision boundary'); grid on; ylim([1e-6 1]);
xlabel('rho_phi = phase error / (pi/M)'); ylabel('BER');
title(sprintf('Normalized Phase-Offset Sensitivity at %g dB',cfg.phaseEbN0dB));
legend('Location','northwest');
psk.saveFigure(fig,cfg,"05_phase_offset_sensitivity"); close(fig);
end
