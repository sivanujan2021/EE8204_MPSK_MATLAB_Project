function experiment06_rayleigh(cfg)
%EXPERIMENT06_RAYLEIGH AWGN and flat Rayleigh fading comparison.
rows = table();
channels = ["awgn","rayleigh_equalized","rayleigh_unequalized"];
localCfg = cfg;
localCfg.maxBits = cfg.rayleighBits;
localCfg.chunkBits = min(cfg.chunkBits,cfg.rayleighBits);
localCfg.minErrors = min(cfg.minErrors,50);
for M=cfg.MValues
    for snrDb=cfg.rayleighEbN0dB
        for channel=channels
            r=psk.runMonteCarloPoint(M,snrDb,cfg.mapping,channel,localCfg, ...
                cfg.randomSeed+60000*M+round(100*snrDb)+find(channels==channel));
            rows=[rows;struct2table(r)]; %#ok<AGROW>
        end
    end
end
writetable(rows,fullfile(cfg.csvDir,'06_rayleigh_comparison.csv'));
fig=figure('Name','Channel comparison','Color','w');
tiledlayout(2,2,'Padding','compact');
for M=cfg.MValues
    nexttile; hold on;
    for channel=channels
        sub=rows(rows.M==M & rows.channel==channel,:);
        y=sub.BER; y(y==0)=sub.BER_CI_High(y==0);
        semilogy(sub.EbN0dB,y,'o-','LineWidth',1.3,'DisplayName',strrep(channel,'_',' '));
    end
    if M==2
        semilogy(cfg.rayleighEbN0dB,psk.theoryBERRayleighBPSK(cfg.rayleighEbN0dB),'k--','DisplayName','Rayleigh BPSK theory');
    end
    grid on; ylim([1e-5 1]); xlabel('E_b/N_0 (dB)'); ylabel('BER');
    title(psk.modulationLabel(M)); legend('Location','southwest');
end
psk.saveFigure(fig,cfg,"06_awgn_rayleigh_comparison"); close(fig);
end
