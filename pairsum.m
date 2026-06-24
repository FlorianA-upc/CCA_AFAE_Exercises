
test_sum( { @(x,n)pairSum(x,n,24) , @(x,n)pairSum(x,n,11) } )
test_sum( { @(x,n)recsum(x,n,24) , @(x,n)recsum(x,n,11) } )

function s = pairSum(x, n, t);
% computes s = sum(x) by recursive summation
    k = 2;
    nit = floor(n / 2);
    r = mod(n, 2);
    sl = x(:);
    while nit ~= 0
        kk = floor(k / 2);
        for i = 0:(nit - 1)
            sl(k * i + 1) = chop(sl(k * i + 1) + sl(k * i + 1 + kk), t);
        end
        if r == 1
            sl(k * (nit - 1) + 1) = chop(sl(k * (nit - 1) + 1) + sl(k * nit + 1), t);
        end
        k = k * 2;
        r = mod(nit, 2);
        nit = floor(nit / 2);
    end
    s = sl(1);
end
