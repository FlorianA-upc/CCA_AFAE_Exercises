function c = chop(x, t)
%CHOP    Round x to t bits of mantissa


y = abs(x) + (x==0);
e = floor(log2(y) + 1);
%c = (e >= emin+1) ./ (e<=emax+1) .* pow2(round( pow2(x, t-e) ), e-t);
c = pow2(round( pow2(x, t-e) ), e-t);

end
