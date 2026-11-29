function experiment03_constellations(cfg)
%EXPERIMENT03_CONSTELLATIONS Ideal and noisy constellation diagrams.
rng(cfg.randomSeed+3);
fig = figure('Name','Constellations','Color','w');
tiledlayout(numel(cfg.MValues),numel(cfg.constellationEbN0dB),'Padding','compact','TileSpacing','compact');
for M = cfg.MValues
    k = log2(M);
    nBits = cfg.constellationSymbols*k;
    bits = randi([0 1],nBits,1);
    tx = psk.modulate(bits,M,cfg.mapping);
    for snrDb = cfg.constellationEbN0dB
        rx = psk.awgn(tx,M,snrDb);
        nexttile;
        scatter(real(rx),imag(rx),5,'.'); hold on;
        ideal = psk.constellation(M,cfg.mapping);
        plot(real(ideal),imag(ideal),'kx','MarkerSize',8,'LineWidth',1.5);
        axis equal; grid on; xlim([-2 2]); ylim([-2 2]);
        title(sprintf('%s, %g dB',psk.modulationLabel(M),snrDb));
        xlabel('In-phase'); ylabel('Quadrature');
    end
end
psk.saveFigure(fig,cfg,"03_constellation_snr_comparison"); close(fig);
end
