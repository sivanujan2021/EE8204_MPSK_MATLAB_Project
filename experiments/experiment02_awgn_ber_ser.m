function experiment02_awgn_ber_ser(cfg)
%EXPERIMENT02_AWGN_BER_SER Coherent AWGN BER/SER validation.
allRows = table();
for M = cfg.MValues
    for i = 1:numel(cfg.EbN0dB)
        snrDb = cfg.EbN0dB(i);
        trialRows = table();
        for trial = 1:cfg.numTrials
            r = psk.runMonteCarloPoint(M,snrDb,cfg.mapping,"awgn",cfg, ...
                cfg.randomSeed + 100000*M + 1000*i + trial);
            trialRows = [trialRows; struct2table(r)]; %#ok<AGROW>
        end
        totalBits = sum(trialRows.totalBits);
        totalBE = sum(trialRows.bitErrors);
        totalSymbols = sum(trialRows.totalSymbols);
        totalSE = sum(trialRows.symbolErrors);
        [lo,hi] = psk.wilsonInterval(totalBE,totalBits,cfg.confidence);
        row = table(M,psk.modulationLabel(M),snrDb,totalBits,totalBE,totalBE/totalBits,lo,hi, ...
            totalSymbols,totalSE,totalSE/totalSymbols,psk.theoryBERAWGN(M,snrDb), ...
            psk.theorySERAWGN(M,snrDb,true), ...
            'VariableNames',{'M','Scheme','EbN0dB','NumBits','BitErrors','BER','BER_CI_Low','BER_CI_High', ...
            'NumSymbols','SymbolErrors','SER','TheoryBER','TheorySER'});
        allRows = [allRows; row]; %#ok<AGROW>
    end
end
writetable(allRows,fullfile(cfg.csvDir,'02_awgn_ber_ser.csv'));
save(fullfile(cfg.matDir,'02_awgn_ber_ser.mat'),'allRows');

fig = figure('Name','AWGN BER and SER','Color','w');
tiledlayout(1,2,'Padding','compact');
nexttile; hold on;
for M = cfg.MValues
    sub = allRows(allRows.M==M,:);
    displayBER = sub.BER;
    displayBER(displayBER==0) = sub.BER_CI_High(displayBER==0);
    semilogy(sub.EbN0dB,sub.TheoryBER,'-','LineWidth',1.5,'DisplayName',psk.modulationLabel(M)+" theory");
    semilogy(sub.EbN0dB,displayBER,'o','LineWidth',1.1,'DisplayName',psk.modulationLabel(M)+" sim");
end
grid on; ylim([1e-6 1]); xlabel('E_b/N_0 (dB)'); ylabel('BER');
title('Coherent M-PSK in AWGN'); legend('Location','southwest');
nexttile; hold on;
for M = cfg.MValues
    sub = allRows(allRows.M==M,:);
    displaySER = max(sub.SER,1./max(sub.NumSymbols,1));
    semilogy(sub.EbN0dB,sub.TheorySER,'-','LineWidth',1.5,'DisplayName',psk.modulationLabel(M)+" theory");
    semilogy(sub.EbN0dB,displaySER,'s','LineWidth',1.1,'DisplayName',psk.modulationLabel(M)+" sim");
end
grid on; ylim([1e-6 1]); xlabel('E_b/N_0 (dB)'); ylabel('SER');
title('Symbol Error Rate'); legend('Location','southwest');
psk.saveFigure(fig,cfg,"02_awgn_ber_ser"); close(fig);
end
