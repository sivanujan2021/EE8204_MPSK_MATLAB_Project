function experiment09_psd_bandwidth(cfg)
%EXPERIMENT09_PSD_BANDWIDTH Fixed-bit-rate and fixed-symbol-rate PSD comparisons.
rng(cfg.randomSeed+9);
rows=table();
fig=figure('Name','PSD comparisons','Color','w');
tiledlayout(1,2,'Padding','compact');
nexttile; hold on;
for M=cfg.MValues
    k=log2(M); Rs=cfg.bitRate/k; fs=cfg.sps*Rs;
    bits=randi([0 1],cfg.psdSymbols*k,1); tx=psk.modulate(bits,M,cfg.mapping);
    taps=psk.rrcTaps(cfg.psdRolloff,cfg.sps,cfg.rrcSpanSymbols);
    wave=psk.upsampleFilter(tx,taps,cfg.sps);
    [f,p]=psk.psdEstimate(wave,fs);
    plot(f,10*log10(p/max(p)+eps),'LineWidth',1.2,'DisplayName',psk.modulationLabel(M));
    bw=psk.occupiedBandwidth(wave,fs,0.99);
    rows=[rows;table(M,psk.modulationLabel(M),"fixed_bit_rate",cfg.bitRate,Rs,fs,bw, ...
        'VariableNames',{'M','Scheme','Comparison','BitRate','SymbolRate','SampleRate','OccupiedBandwidth99Hz'})]; %#ok<AGROW>
end
grid on; xlabel('Frequency (Hz)'); ylabel('Normalized PSD (dB)'); ylim([-80 5]);
title('Fixed Bit Rate'); legend('Location','best');
nexttile; hold on;
for M=cfg.MValues
    k=log2(M); Rs=cfg.referenceSymbolRate; Rb=k*Rs; fs=cfg.sps*Rs;
    bits=randi([0 1],cfg.psdSymbols*k,1); tx=psk.modulate(bits,M,cfg.mapping);
    taps=psk.rrcTaps(cfg.psdRolloff,cfg.sps,cfg.rrcSpanSymbols);
    wave=psk.upsampleFilter(tx,taps,cfg.sps);
    [f,p]=psk.psdEstimate(wave,fs);
    plot(f,10*log10(p/max(p)+eps),'LineWidth',1.2,'DisplayName',psk.modulationLabel(M));
    bw=psk.occupiedBandwidth(wave,fs,0.99);
    rows=[rows;table(M,psk.modulationLabel(M),"fixed_symbol_rate",Rb,Rs,fs,bw, ...
        'VariableNames',{'M','Scheme','Comparison','BitRate','SymbolRate','SampleRate','OccupiedBandwidth99Hz'})]; %#ok<AGROW>
end
grid on; xlabel('Frequency (Hz)'); ylabel('Normalized PSD (dB)'); ylim([-80 5]);
title('Fixed Symbol Rate'); legend('Location','best');
writetable(rows,fullfile(cfg.csvDir,'09_psd_bandwidth.csv'));
psk.saveFigure(fig,cfg,"09_psd_fixed_rate_comparisons"); close(fig);
end
