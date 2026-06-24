
test_sum( { @(x,n)blockSum(x,n,24) , @(x,n)blockSum(x,n,11) } )
test_sum( { @(x,n)recsum(x,n,24) , @(x,n)recsum(x,n,11) } )

function s = blockSum(x, n, t);
% computes s = sum(x) by recursive summation
    sqrn = floor(sqrt(n));
    sl = zeros(sqrn + 1, 1);
    for i = 1:sqrn
        sl(i) = recsum(x(((i - 1) * sqrn + 1):(i * sqrn)), sqrn, t);
    end
    if sqrn < ceil(sqrt(n))
        sl(sqrn + 1) = recsum(x((sqrn * sqrn + 1):n), n - sqrn * sqrn, t);
    else
        sl(sqrn + 1) = 0;
    end
    s = recsum(sl, sqrn + 1, 2 * t);
end
