function [x,n] = newton_pt(f,a,b,tol)
d2 = @(x) (f(x+1e-4)-2*f(x)+f(x-1e-4))/1e-8;
if f(a)*d2(a) > 0, x = a; else, x = b; end   % diem Fourier
for n = 1:200
    dx = f(x)/((f(x+1e-6)-f(x-1e-6))/2e-6); x = x - dx;
    if abs(dx) <= tol, return; end
end
error('Newton khong hoi tu.');
end
