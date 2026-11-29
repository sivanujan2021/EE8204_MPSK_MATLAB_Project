function experiment04_pulse_shaping(cfg)
%EXPERIMENT04_PULSE_SHAPING RRC filtering, matched filtering, EVM, and eye diagrams.
rng(cfg.randomSeed+4);
rows = table();
for M = cfg.MValues
    nBits = psk.ensureBitCount(cfg.pulseBits,M);
    bits = randi([0 1],nBits,1);
    [tx,txWords] = psk.modulate(bits,M,cfg.mapping);
    for alpha = cfg.rrcRolloff
        taps = psk.rrcTaps(alpha,cfg.sps,cfg.rrcSpanSymbols);
        waveform = psk.upsampleFilter(tx,taps,cfg.sps);
        for snrDb = cfg.pulseEbN0dB
            n0 = psk.noiseVariance(M,snrDb);
            noise = sqrt(n0/2)*(randn(size(waveform))+1j*randn(size(waveform)));
            rxWave = waveform+noise;
            sampled = psk.matchedFilterSample(rxWave,taps,cfg.sps,numel(tx));
            [rxBits,rxWords] = psk.demodulate(sampled,M,cfg.mapping);
            met = psk.berSer(bits,rxBits,txWords,rxWords);
            row = table(M,psk.modulationLabel(M),alpha,snrDb,met.ber,met.ser, ...
                psk.evmRMS(tx(1:numel(sampled)),sampled),psk.paprDB(waveform), ...
                'VariableNames',{'M','Scheme','Rolloff','EbN0dB','BER','SER','EVM_RMS','ComplexEnvelopePAPR_dB'});
            rows = [rows;row]; %#ok<AGROW>
        end
    end
end
writetable(rows,fullfile(cfg.csvDir,'04_pulse_shaping.csv'));

% Eye diagram for QPSK at high SNR.
M = 4; alpha = cfg.rrcRolloff(1); nBits = psk.ensureBitCount(cfg.pulseBits,M);
bits = randi([0 1],nBits,1); tx = psk.modulate(bits,M,cfg.mapping);
taps = psk.rrcTaps(alpha,cfg.sps,cfg.rrcSpanSymbols);
wave = psk.upsampleFilter(tx,taps,cfg.sps);
n0 = psk.noiseVariance(M,max(cfg.pulseEbN0dB));
rxWave = wave+sqrt(n0/2)*(randn(size(wave))+1j*randn(size(wave)));
[~,filtered] = psk.matchedFilterSample(rxWave,taps,cfg.sps,numel(tx));
delay = numel(taps)-1;
valid = filtered(delay+1:end);
traceLength = 2*cfg.sps;
numTraces = min(80,floor(numel(valid)/traceLength));
fig = figure('Name','RRC pulse shaping','Color','w');
tiledlayout(1,2,'Padding','compact');
nexttile; hold on;
for i=1:numTraces
    segment = real(valid((i-1)*traceLength+1:i*traceLength));
    plot((0:traceLength-1)/cfg.sps,segment,'Color',[0.65 0.65 0.65]);
end
grid on; xlabel('Symbol intervals'); ylabel('Matched-filter output');
title(sprintf('QPSK Eye Diagram, alpha=%.2f',alpha));
nexttile;
hold on;
for alpha = cfg.rrcRolloff
    taps = psk.rrcTaps(alpha,cfg.sps,cfg.rrcSpanSymbols);
    [f,p] = psk.psdEstimate(taps,cfg.sps);
    plot(f,10*log10(p/max(p)+eps),'LineWidth',1.3,'DisplayName',sprintf('alpha=%.2f',alpha));
end
xlim([-1.5 1.5]); ylim([-80 5]); grid on;
xlabel('Normalized frequency (cycles/symbol)'); ylabel('Normalized PSD (dB)');
title('RRC Filter Spectra'); legend('Location','best');
psk.saveFigure(fig,cfg,"04_rrc_eye_and_spectra"); close(fig);
end
