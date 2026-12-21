function [a,b] = hq_mu(x,y)          % y = a*b^x
assert(all(y>0),'Can y > 0.');
[A,B] = hq_tuyentinh(x,log(y)); a = exp(A); b = exp(B);
end
