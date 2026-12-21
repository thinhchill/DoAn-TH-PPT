function [a,b] = hq_mu_e(x,y)        % y = a*e^(b*x)
assert(all(y>0),'Can y > 0.');
[A,b] = hq_tuyentinh(x,log(y)); a = exp(A);
end
