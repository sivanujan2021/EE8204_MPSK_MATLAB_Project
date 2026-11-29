function experiment01_psk_properties(cfg)
%EXPERIMENT01_PSK_PROPERTIES Geometry, mapping, distance, and efficiency.
rng(cfg.randomSeed);
rows = table();
for M = cfg.MValues
    k = log2(M);
    labels = psk.grayLabels(M);
    hamming = zeros(M,1);
    for i = 1:M
        a = uint64(labels(i));
        b = uint64(labels(mod(i,M)+1));
        hamming(i) = sum(bitget(bitxor(a,b), 1:k));
    end
    rows = [rows; table(M, psk.modulationLabel(M), k, 360/M, rad2deg(psk.phaseOffset(M)), ...
        psk.minDistance(M,1,"Es"), psk.minDistance(M,1,"Eb"), mean(hamming), ...
        'VariableNames', {'M','Scheme','BitsPerSymbol','AngularSpacingDeg','PhaseReferenceDeg', ...
        'Dmin_Es1','Dmin_Eb1','MeanAdjacentGrayHammingDistance'})]; %#ok<AGROW>
end
writetable(rows, fullfile(cfg.csvDir, '01_psk_properties.csv'));

fig = figure('Name','PSK properties','Color','w');
tiledlayout(1,2,'Padding','compact');
nexttile;
plot(rows.BitsPerSymbol, rows.Dmin_Es1, 'o-', 'LineWidth', 1.5);
hold on;
plot(rows.BitsPerSymbol, rows.Dmin_Eb1, 's--', 'LineWidth', 1.5);
grid on; xlabel('Bits per symbol'); ylabel('Minimum distance');
legend('Equal E_s','Equal E_b','Location','best');
title('M-PSK Minimum Euclidean Distance');
nexttile;
alpha = cfg.psdRolloff;
efficiency = rows.BitsPerSymbol/(1+alpha);
bar(categorical(rows.Scheme), efficiency);
ylabel('bits/s/Hz'); grid on;
title(sprintf('Nominal Spectral Efficiency, roll-off = %.2f',alpha));
psk.saveFigure(fig,cfg,"01_psk_properties");
close(fig);
end
