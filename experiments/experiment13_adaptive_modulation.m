function experiment13_adaptive_modulation(cfg)
%EXPERIMENT13_ADAPTIVE_MODULATION Actual SNR-driven adaptive M-PSK extension.
% Chooses the highest M whose theoretical Gray-coded BER satisfies targetBER.
rng(cfg.randomSeed+13);
thresholds=zeros(size(cfg.MValues));
for i=1:numel(cfg.MValues)
    thresholds(i)=psk.requiredSNR(cfg.MValues(i),cfg.targetBER);
end
rows=table();
for block=1:numel(cfg.adaptiveSNRdB)
    snrDb=cfg.adaptiveSNRdB(block);
    feasible=cfg.MValues(thresholds<=snrDb);
    if isempty(feasible)
        M=2;
    else
        M=max(feasible);
    end
    k=log2(M);
    bits=randi([0 1],cfg.adaptiveBlockSymbols*k,1);
    tx=psk.modulate(bits,M,cfg.mapping);
    rx=psk.awgn(tx,M,snrDb);
    rxBits=psk.demodulate(rx,M,cfg.mapping);
    ber=mean(rxBits~=bits);
    goodput=k*(1-ber);
    rows=[rows;table(block,snrDb,M,psk.modulationLabel(M),k,ber,goodput, ...
        'VariableNames',{'Block','EbN0dB','SelectedM','Scheme','BitsPerSymbol','BER','GoodputBitsPerSymbol'})]; %#ok<AGROW>
end
writetable(rows,fullfile(cfg.csvDir,'13_adaptive_modulation.csv'));
fig=figure('Name','Adaptive modulation','Color','w');
tiledlayout(3,1,'Padding','compact');
nexttile; stairs(rows.Block,rows.EbN0dB,'LineWidth',1.5); grid on; ylabel('E_b/N_0 (dB)'); title(sprintf('Adaptive M-PSK, target BER = %g',cfg.targetBER));
nexttile; stairs(rows.Block,rows.SelectedM,'LineWidth',1.5); grid on; ylabel('Selected M'); yticks(cfg.MValues);
nexttile; stairs(rows.Block,rows.GoodputBitsPerSymbol,'LineWidth',1.5); grid on; xlabel('Channel block'); ylabel('Goodput (bits/symbol)');
psk.saveFigure(fig,cfg,"13_adaptive_modulation"); close(fig);
end
