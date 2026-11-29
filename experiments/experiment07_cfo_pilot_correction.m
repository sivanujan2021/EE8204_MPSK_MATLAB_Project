function experiment07_cfo_pilot_correction(cfg)
%EXPERIMENT07_CFO_PILOT_CORRECTION Distributed-pilot CFO and phase correction.
rng(cfg.randomSeed+7);
rows=table();
for M=cfg.cfoMValues
    k=log2(M);
    N=cfg.cfoPacketSymbols;
    pilotIdx=unique(round(linspace(1,N,cfg.cfoPilotCount))).';
    dataMask=true(N,1); dataMask(pilotIdx)=false; dataIdx=find(dataMask);
    for offset=cfg.cfoOffsets
        for trial=1:cfg.cfoTrials
            bits=randi([0 1],numel(dataIdx)*k,1);
            dataSymbols=psk.modulate(bits,M,cfg.mapping);
            tx=zeros(N,1); tx(dataIdx)=dataSymbols;
            tx(pilotIdx)=exp(1j*psk.phaseOffset(M));
            initialPhase=deg2rad(20);
            impaired=psk.applyFrequencyOffset(tx,offset,initialPhase);
            rx=psk.awgn(impaired,M,cfg.cfoEbN0dB);
            [beforeBits,~]=psk.demodulate(rx(dataIdx),M,cfg.mapping);
            beforeBER=mean(beforeBits~=bits);
            [fHat,pHat,fitRMSE]=psk.estimateCFOFromPilots(rx,tx,pilotIdx);
            corrected=psk.frequencyCorrect(rx,fHat,pHat);
            [afterBits,~]=psk.demodulate(corrected(dataIdx),M,cfg.mapping);
            afterBER=mean(afterBits~=bits);
            overhead=numel(pilotIdx)/N;
            bitGoodput=k*(1-overhead)*(1-afterBER);
            rows=[rows;table(M,psk.modulationLabel(M),offset,trial,fHat,fHat-offset,pHat,fitRMSE,beforeBER,afterBER,overhead,bitGoodput, ...
                'VariableNames',{'M','Scheme','TrueCFO','Trial','EstimatedCFO','CFOError','EstimatedPhaseRad','PilotFitRMSE','BERBefore','BERAfter','PilotOverhead','GoodputBitsPerSymbol'})]; %#ok<AGROW>
        end
    end
end
writetable(rows,fullfile(cfg.csvDir,'07_cfo_pilot_correction.csv'));
summary=groupsummary(rows,{'M','Scheme','TrueCFO'},{'mean','std'},{'CFOError','BERBefore','BERAfter','GoodputBitsPerSymbol'});
writetable(summary,fullfile(cfg.csvDir,'07_cfo_pilot_summary.csv'));
fig=figure('Name','CFO correction','Color','w');
tiledlayout(1,2,'Padding','compact');
nexttile; hold on;
for M=cfg.cfoMValues
    sub=summary(summary.M==M,:);
    semilogy(sub.TrueCFO,max(sub.mean_BERBefore,1e-6),'o--','LineWidth',1.3,'DisplayName',psk.modulationLabel(M)+" before");
    semilogy(sub.TrueCFO,max(sub.mean_BERAfter,1e-6),'s-','LineWidth',1.3,'DisplayName',psk.modulationLabel(M)+" after");
end
grid on; xlabel('CFO (cycles/symbol)'); ylabel('BER'); title('Pilot-Assisted Carrier Correction'); legend('Location','best');
nexttile; hold on;
for M=cfg.cfoMValues
    sub=summary(summary.M==M,:);
    plot(sub.TrueCFO,sub.mean_GoodputBitsPerSymbol,'o-','LineWidth',1.3,'DisplayName',psk.modulationLabel(M));
end
grid on; xlabel('CFO (cycles/symbol)'); ylabel('Goodput (bits/symbol)'); title('Pilot Overhead and Goodput'); legend('Location','best');
psk.saveFigure(fig,cfg,"07_cfo_pilot_correction"); close(fig);
end
