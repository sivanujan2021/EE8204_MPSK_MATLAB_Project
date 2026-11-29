function y = qfuncLocal(x)
%QFUNCLOCAL Gaussian Q-function without a toolbox dependency.
y = 0.5 * erfc(x/sqrt(2));
end
