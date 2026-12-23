function [x1,n] = tieptuyen(fx,a,b,saiso)
h = 1e-6;
dfx = @(x)(fx(x+h)-fx(x-h))/(2*h);
d2fx = @(x)(fx(x+h)-2*fx(x)+ fx(x-h))/h^2;
    if fx(a)*d2fx(a)>0
        x0 = a;
    elseif fx(b)*d2fx(b)>0
        x0 = b;
    else
        x0 = (a+b)/2;
    end
    
    x1 = x0 - (fx(x0)/dfx(x0));
    n = 1;
    
    while abs(x1 - x0) >= saiso
        n = n+1;
        x0 = x1;
        x1 = x0 - (fx(x0)/dfx(x0));
    end
end

