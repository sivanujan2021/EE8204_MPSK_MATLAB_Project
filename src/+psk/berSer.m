function metrics = berSer(txBits, rxBits, txWords, rxWords)
%BERSER Calculate bit and symbol error metrics.
nb = min(numel(txBits), numel(rxBits));
ns = min(numel(txWords), numel(rxWords));
bitErrors = sum(txBits(1:nb) ~= rxBits(1:nb));
symbolErrors = sum(txWords(1:ns) ~= rxWords(1:ns));
metrics.numBits = nb;
metrics.bitErrors = bitErrors;
metrics.ber = bitErrors/nb;
metrics.numSymbols = ns;
metrics.symbolErrors = symbolErrors;
metrics.ser = symbolErrors/ns;
end
