function experiment12_design_tradeoff(cfg)
%EXPERIMENT12_DESIGN_TRADEOFF Spectral efficiency versus required SNR.
rows=table();
for M=cfg.MValues
    required=psk.requiredSNR(M,cfg.targetBER);
    k=log2(M);
    efficiency=k/(1+cfg.psdRolloff);
    rows=[rows;table(M,psk.modulationLabel(M),k,efficiency,required,psk.minDistance(M,1,"Eb"), ...
        'VariableNames',{'M','Scheme','BitsPerSymbol','SpectralEfficiency','RequiredEbN0dB','DminAtEb1'})]; %#ok<AGROW>
end
writetable(rows,fullfile(cfg.csvDir,'12_design_tradeoff.csv'));
fig=figure('Name','Design tradeoff','Color','w');
scatter(rows.SpectralEfficiency,rows.RequiredEbN0dB,80,rows.M,'filled'); grid on;
xlabel('Spectral efficiency (bits/s/Hz)'); ylabel(sprintf('Required E_b/N_0 for BER=%g (dB)',cfg.targetBER));
title('M-PSK Power-Bandwidth Trade-off');
for i=1:height(rows)
    text(rows.SpectralEfficiency(i)+0.02,rows.RequiredEbN0dB(i),rows.Scheme(i));
end
psk.saveFigure(fig,cfg,"12_design_tradeoff"); close(fig);
end
