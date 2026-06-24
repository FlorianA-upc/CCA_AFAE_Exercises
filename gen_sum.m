function x = gen_sum(num,n)
rng(1)
switch(num)
case 1
  x = rand(n,1);
case 2
  x = (rand(n,1)-0.5)*2;
case 3
  x = logspace(-10,10,n);
  x = x(randperm(n));
otherwise
  error('Wrong test case number');
end

end
