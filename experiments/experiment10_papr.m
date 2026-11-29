function experiment10_papr(cfg)
%EXPERIMENT10_PAPR Complex-envelope and real-passband PAPR.
rng(cfg.randomSeed+10);
rows=table();
for M=cfg.MValues
    k=log2(M);
    for trial=1:cfg.paprTrials
        bits=randi([0 1],cfg.paprSymbolsPerTrial*k,1);
        tx=psk.modulate(bits,M,cfg.mapping);
        taps=psk.rrcTaps(cfg.psdRolloff,cfg.paprSps,cfg.rrcSpanSymbols);
        wave=psk.upsampleFilter(tx,taps,cfg.paprSps);
        t=(0:numel(wave)-1).';
        carrier=exp(1j*2*pi*cfg.carrierCyclesPerSymbol*t/cfg.paprSps);
        passband=real(wave.*carrier);
        rows=[rows;table(M,psk.modulationLabel(M),trial,psk.paprDB(wave),psk.paprDB(passband), ...
            'VariableNames',{'M','Scheme','Trial','ComplexEnvelopePAPR_dB','RealPassbandPAPR_dB'})]; %#ok<AGROW>
    end
end
writetable(rows,fullfile(cfg.csvDir,'10_papr.csv'));
fig=figure('Name','PAPR','Color','w');
tiledlayout(1,2,'Padding','compact');
nexttile; boxchart(categorical(rows.Scheme),rows.ComplexEnvelopePAPR_dB); grid on; ylabel('PAPR (dB)'); title('Complex Envelope');
nexttile; boxchart(categorical(rows.Scheme),rows.RealPassbandPAPR_dB); grid on; ylabel('PAPR (dB)'); title('Real Passband');
psk.saveFigure(fig,cfg,"10_papr_comparison"); close(fig);
end
