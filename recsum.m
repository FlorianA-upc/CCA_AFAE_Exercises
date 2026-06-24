function s = recsum(x, n, t);
% computes s = sum(x) by recursive summation
  s = 0;
  for i=1:n
    s = chop(s + x(i), t);
  end
end
