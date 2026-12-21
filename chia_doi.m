function [c,n] = chia_doi(f,a,b,tol)
n = 0; c = (a+b)/2;
while (b-a)/2 > tol && f(c) ~= 0 && n < 1000
    if f(a)*f(c) < 0, b = c; else, a = c; end
    c = (a+b)/2; n = n+1;
end
end
