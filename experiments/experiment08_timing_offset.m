function experiment08_timing_offset(cfg)
%EXPERIMENT08_TIMING_OFFSET Matched-filter sampling sensitivity to timing error.
rng(cfg.randomSeed+8);
rows=table();
for M=cfg.timingMValues
    nBits=psk.ensureBitCount(cfg.timingBits,M);
    bits=randi([0 1],nBits,1);
    [tx,txWords]=psk.modulate(bits,M,cfg.mapping);
    taps=psk.rrcTaps(cfg.psdRolloff,cfg.sps,cfg.rrcSpanSymbols);
    wave=psk.upsampleFilter(tx,taps,cfg.sps);
    n0=psk.noiseVariance(M,cfg.timingEbN0dB);
    for offset=cfg.timingOffsetsSymbols
        delayed=psk.fractionalDelay(wave,offset*cfg.sps);
        rxWave=delayed+sqrt(n0/2)*(randn(size(delayed))+1j*randn(size(delayed)));
        samples=psk.matchedFilterSample(rxWave,taps,cfg.sps,numel(tx));
        [rxBits,rxWords]=psk.demodulate(samples,M,cfg.mapping);
        met=psk.berSer(bits,rxBits,txWords,rxWords);
        rows=[rows;table(M,psk.modulationLabel(M),offset,met.ber,met.ser,psk.evmRMS(tx(1:numel(samples)),samples), ...
            'VariableNames',{'M','Scheme','TimingOffsetSymbols','BER','SER','EVM_RMS'})]; %#ok<AGROW>
    end
end
writetable(rows,fullfile(cfg.csvDir,'08_timing_offset.csv'));
fig=figure('Name','Timing offset','Color','w'); hold on;
for M=cfg.timingMValues
    sub=rows(rows.M==M,:);
    semilogy(sub.TimingOffsetSymbols,max(sub.BER,1/cfg.timingBits),'o-','LineWidth',1.5,'DisplayName',psk.modulationLabel(M));
end
grid on; xlabel('Timing offset (symbol intervals)'); ylabel('BER');
title(sprintf('Timing-Offset Sensitivity at %g dB',cfg.timingEbN0dB)); legend('Location','best');
psk.saveFigure(fig,cfg,"08_timing_offset_sensitivity"); close(fig);
end
