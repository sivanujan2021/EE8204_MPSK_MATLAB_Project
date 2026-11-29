function result = runMonteCarloPoint(M, EbN0dB, mapping, channel, cfg, seed)
%RUNMONTECARLOPOINT Adaptive-sample Monte Carlo BER/SER point.
arguments
    M (1,1) double
    EbN0dB (1,1) double
    mapping (1,1) string
    channel (1,1) string
    cfg (1,1) struct
    seed (1,1) double
end
rng(seed, 'twister');
totalBits = 0; bitErrors = 0; totalSymbols = 0; symbolErrors = 0;
tStart = tic;
while totalBits < cfg.maxBits && bitErrors < cfg.minErrors
    request = min(cfg.chunkBits, cfg.maxBits-totalBits);
    nBits = psk.ensureBitCount(request, M);
    if nBits <= 0, break; end
    bits = randi([0 1], nBits, 1);
    [tx, txWords] = psk.modulate(bits, M, mapping);
    switch channel
        case "ideal"
            rx = tx;
        case "awgn"
            rx = psk.awgn(tx, M, EbN0dB);
        case "rayleigh_equalized"
            rx = psk.rayleigh(tx, M, EbN0dB, true);
        case "rayleigh_unequalized"
            rx = psk.rayleigh(tx, M, EbN0dB, false);
        otherwise
            error('Unknown channel: %s', channel);
    end
    [rxBits, rxWords] = psk.demodulate(rx, M, mapping);
    m = psk.berSer(bits, rxBits, txWords, rxWords);
    totalBits = totalBits + m.numBits;
    bitErrors = bitErrors + m.bitErrors;
    totalSymbols = totalSymbols + m.numSymbols;
    symbolErrors = symbolErrors + m.symbolErrors;
end
runtime = toc(tStart);
[ciLow, ciHigh] = psk.wilsonInterval(bitErrors, totalBits, cfg.confidence);
result.M = M;
result.scheme = psk.modulationLabel(M);
result.EbN0dB = EbN0dB;
result.channel = channel;
result.totalBits = totalBits;
result.bitErrors = bitErrors;
result.BER = bitErrors/totalBits;
result.BER_CI_Low = ciLow;
result.BER_CI_High = ciHigh;
result.totalSymbols = totalSymbols;
result.symbolErrors = symbolErrors;
result.SER = symbolErrors/totalSymbols;
result.runtimeSeconds = runtime;
result.stoppedByErrorTarget = bitErrors >= cfg.minErrors;
end
