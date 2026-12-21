function [x,n] = lap_don(f,a,b,tol)
% g(x) = x - f(x)/M, M la dao ham co tri tuyet doi lon nhat tren [a,b]
t = linspace(a,b,1000); d = (f(t+1e-6)-f(t-1e-6))/2e-6;
assert(all(d>0) || all(d<0), 'f''(x) doi dau, hay thu hep khoang.');
[~,i] = max(abs(d)); M = d(i); q = 1 - min(abs(d))/abs(M);
x = (a+b)/2;
for n = 1:10000
    xm = x - f(x)/M; e = q/(1-q)*abs(xm-x); x = xm;
    if e <= tol, return; end
end
error('Phep lap khong hoi tu.');
end
