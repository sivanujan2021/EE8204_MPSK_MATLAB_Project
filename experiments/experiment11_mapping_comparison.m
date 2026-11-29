function experiment11_mapping_comparison(cfg)
%EXPERIMENT11_MAPPING_COMPARISON Gray versus natural binary labelling.
rng(cfg.randomSeed+11);
rows=table();
for M=cfg.MValues
    nBits=psk.ensureBitCount(cfg.mappingBits,M);
    bits=randi([0 1],nBits,1);
    for mapping=["gray","binary"]
        [tx,txWords]=psk.modulate(bits,M,mapping);
        for snrDb=cfg.mappingEbN0dB
            rx=psk.awgn(tx,M,snrDb);
            [rxBits,rxWords]=psk.demodulate(rx,M,mapping);
            met=psk.berSer(bits,rxBits,txWords,rxWords);
            rows=[rows;table(M,psk.modulationLabel(M),mapping,snrDb,met.ber,met.ser, ...
                'VariableNames',{'M','Scheme','Mapping','EbN0dB','BER','SER'})]; %#ok<AGROW>
        end
    end
end
writetable(rows,fullfile(cfg.csvDir,'11_mapping_comparison.csv'));
fig=figure('Name','Mapping comparison','Color','w');
tiledlayout(2,2,'Padding','compact');
for M=cfg.MValues
    nexttile; hold on;
    for mapping=["gray","binary"]
        sub=rows(rows.M==M & rows.Mapping==mapping,:);
        semilogy(sub.EbN0dB,max(sub.BER,1/cfg.mappingBits),'o-','LineWidth',1.2,'DisplayName',mapping);
    end
    grid on; ylim([1e-5 1]); xlabel('E_b/N_0 (dB)'); ylabel('BER'); title(psk.modulationLabel(M)); legend('Location','southwest');
end
psk.saveFigure(fig,cfg,"11_gray_vs_binary"); close(fig);
end
