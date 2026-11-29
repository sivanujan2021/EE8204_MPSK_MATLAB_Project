function ser = theorySERAWGN(M, EbN0dB, exactHighOrder)
%THEORYSERAWGN Coherent M-PSK symbol error probability.
arguments
    M (1,1) double
    EbN0dB double
    exactHighOrder (1,1) logical = true
end
psk.validateM(M);
gammaB = 10.^(EbN0dB/10);
k = log2(M);
gammaS = k .* gammaB;
if M == 2
    ser = psk.qfuncLocal(sqrt(2*gammaB));
elseif M == 4
    q = psk.qfuncLocal(sqrt(gammaS));
    ser = 2*q - q.^2;
elseif exactHighOrder
    ser = arrayfun(@(g) exactIntegral(M, g), gammaS);
else
    ser = 2 .* psk.qfuncLocal(sqrt(2*gammaS).*sin(pi/M));
end
end

function value = exactIntegral(M, gammaS)
g = sin(pi/M)^2;
upper = (M-1)*pi/M;
integrand = @(theta) exp(-gammaS*g ./ max(sin(theta).^2, realmin));
value = integral(integrand, 0, upper, 'RelTol', 1e-8, 'AbsTol', 1e-12) / pi;
value = min(max(value, 0), 1);
end
