function runAllExperiments(cfg)
%RUNALLEXPERIMENTS Execute the selected M-PSK experiments.
arguments
    cfg (1,1) struct
end

if ~exist(cfg.outputDir, 'dir')
    mkdir(cfg.outputDir);
end
mkdirIfMissing(fullfile(cfg.outputDir, 'figures'));
mkdirIfMissing(fullfile(cfg.outputDir, 'csv'));
mkdirIfMissing(fullfile(cfg.outputDir, 'mat'));

save(fullfile(cfg.outputDir, 'mat', 'configuration.mat'), 'cfg');
writeConfigJSON(cfg, fullfile(cfg.outputDir, 'configuration.json'));

experiments = {
    @experiment01_psk_properties
    @experiment02_awgn_ber_ser
    @experiment03_constellations
    @experiment04_pulse_shaping
    @experiment05_phase_offset
    @experiment06_rayleigh
    @experiment07_cfo_pilot_correction
    @experiment08_timing_offset
    @experiment09_psd_bandwidth
    @experiment10_papr
    @experiment11_mapping_comparison
    @experiment12_design_tradeoff
    @experiment13_adaptive_modulation
};

status = strings(numel(experiments), 1);
message = strings(numel(experiments), 1);
started = datetime('now');

for i = 1:numel(experiments)
    name = func2str(experiments{i});
    fprintf('\n[%02d/%02d] Running %s ...\n', i, numel(experiments), name);
    try
        experiments{i}(cfg);
        status(i) = "PASS";
        message(i) = "Completed";
    catch ME
        status(i) = "FAIL";
        message(i) = string(ME.message);
        warning('%s failed: %s', name, ME.message);
        if cfg.stopOnError
            rethrow(ME);
        end
    end
end

finished = datetime('now');
summary = table(string(cellfun(@func2str, experiments, 'UniformOutput', false)), ...
    status, message, 'VariableNames', {'Experiment','Status','Message'});
writetable(summary, fullfile(cfg.outputDir, 'csv', '00_run_summary.csv'));
save(fullfile(cfg.outputDir, 'mat', 'run_summary.mat'), 'summary', 'started', 'finished');

disp(summary);
fprintf('\nRun completed. Results are in:\n  %s\n', cfg.outputDir);
end

function mkdirIfMissing(folder)
if ~exist(folder, 'dir')
    mkdir(folder);
end
end

function writeConfigJSON(cfg, fileName)
serializable = cfg;
fields = fieldnames(serializable);
for i = 1:numel(fields)
    value = serializable.(fields{i});
    if isstring(value)
        serializable.(fields{i}) = cellstr(value);
    end
end
fid = fopen(fileName, 'w');
if fid < 0
    error('Could not open %s for writing.', fileName);
end
cleanup = onCleanup(@() fclose(fid));
fwrite(fid, jsonencode(serializable, 'PrettyPrint', true), 'char');
end
