function saveFigure(fig, cfg, baseName)
%SAVEFIGURE Save a report-quality PNG and PDF.
if ~exist(cfg.figureDir, 'dir')
    mkdir(cfg.figureDir);
end
pngFile = fullfile(cfg.figureDir, baseName + ".png");
pdfFile = fullfile(cfg.figureDir, baseName + ".pdf");
try
    exportgraphics(fig, pngFile, 'Resolution', 300);
    exportgraphics(fig, pdfFile, 'ContentType', 'vector');
catch
    print(fig, pngFile, '-dpng', '-r300');
    print(fig, pdfFile, '-dpdf', '-painters');
end
end
