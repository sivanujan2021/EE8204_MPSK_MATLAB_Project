function cfg = defaultConfig(mode)
%DEFAULTCONFIG Return quick or report-quality project settings.
arguments
    mode (1,1) string {mustBeMember(mode,["quick","full"])} = "quick"
end

root = fileparts(fileparts(mfilename('fullpath')));
stamp = char(datetime('now','Format','yyyyMMdd_HHmmss'));

cfg.projectName = "EE8204 Coherent M-PSK Performance Analysis";
cfg.mode = mode;
cfg.rootDir = root;
cfg.outputDir = fullfile(root, 'results', mode + "_" + string(stamp));
cfg.figureDir = fullfile(cfg.outputDir, 'figures');
cfg.csvDir = fullfile(cfg.outputDir, 'csv');
cfg.matDir = fullfile(cfg.outputDir, 'mat');

cfg.MValues = [2 4 8 16];
cfg.mapping = "gray";
cfg.randomSeed = 8204;
cfg.confidence = 0.95;
cfg.stopOnError = false;

cfg.EbN0dB = 0:2:20;
cfg.targetBER = 1e-3;
cfg.minErrors = 100;
cfg.chunkBits = 5e4;
cfg.maxBits = 2e6;
cfg.numTrials = 3;

cfg.constellationEbN0dB = [0 8 16];
cfg.constellationSymbols = 1500;

cfg.sps = 8;
cfg.rrcRolloff = [0.25 0.5 1.0];
cfg.rrcSpanSymbols = 8;
cfg.pulseEbN0dB = [0 8 16];
cfg.pulseBits = 1e5;

cfg.phaseRho = 0:0.25:2;
cfg.phaseEbN0dB = 12;
cfg.phaseBits = 2e5;

cfg.rayleighEbN0dB = 0:4:28;
cfg.rayleighBits = 2e5;

cfg.cfoMValues = [4 16];
cfg.cfoOffsets = [0 1e-5 2.5e-5 5e-5 1e-4];
cfg.cfoEbN0dB = 15;
cfg.cfoPacketSymbols = 2000;
cfg.cfoPilotCount = 128;
cfg.cfoTrials = 10;

cfg.timingMValues = [4 16];
cfg.timingOffsetsSymbols = -0.4:0.1:0.4;
cfg.timingEbN0dB = 15;
cfg.timingBits = 1e5;

cfg.bitRate = 1000;
cfg.referenceSymbolRate = 1000;
cfg.psdSymbols = 5000;
cfg.psdRolloff = 0.25;

cfg.paprTrials = 30;
cfg.paprSymbolsPerTrial = 1000;
cfg.paprSps = 32;
cfg.carrierCyclesPerSymbol = 2;

cfg.mappingEbN0dB = 0:2:18;
cfg.mappingBits = 2e5;

cfg.adaptiveSNRdB = [2 4 6 8 10 12 14 16 18 16 14 12 10 8 6 4];
cfg.adaptiveBlockSymbols = 3000;

if mode == "quick"
    cfg.EbN0dB = 0:4:20;
    cfg.minErrors = 30;
    cfg.chunkBits = 2e4;
    cfg.maxBits = 2e5;
    cfg.numTrials = 1;
    cfg.constellationSymbols = 500;
    cfg.pulseBits = 3e4;
    cfg.phaseBits = 4e4;
    cfg.rayleighEbN0dB = 0:6:24;
    cfg.rayleighBits = 4e4;
    cfg.cfoTrials = 3;
    cfg.cfoPacketSymbols = 500;
    cfg.cfoPilotCount = 32;
    cfg.timingBits = 3e4;
    cfg.psdSymbols = 1500;
    cfg.paprTrials = 8;
    cfg.paprSymbolsPerTrial = 500;
    cfg.mappingBits = 4e4;
    cfg.adaptiveBlockSymbols = 800;
end
end
