function test_sum(method)
%warning('off','all');
close all;
fprintf('===================================================================================================\n');
fprintf('%7s %10s %10s %40s %15s %15s\n','Type','n','Kappa','Method','Backward error','Forward error');

nlist = [1e2 1e3 1e4 1e5 1e6]';
for type_num=[1:2]
  for method_num=1:length(method)
  fprintf('---------------------------------------------------------------------------------------------------\n');
    for n_num = 1:length(nlist)
      n = nlist(n_num);
      x = gen_sum(type_num,n);
      strue = sum(x);
      sabs  = sum(abs(x));
      scond = sabs/abs(strue);
      s    = method{method_num}(x, n);
      bwd_err  = abs(s-strue)/sabs;
      fwd_err  = abs(s-strue)/abs(strue);
      fprintf('%7d %10d %10.1e %40s %15.1e %15.1e\n', type_num, n, scond, functions(method{method_num}).function, bwd_err, fwd_err);
    end
  end
end
fprintf('===================================================================================================\n');
end
