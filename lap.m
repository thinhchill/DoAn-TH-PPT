function [x1,n] = lap(fp,a,b,saiso)
x0 = (a+b)/2;
x1 = fp(x0);
n = 1;

    while abs(x1-x0) >= saiso && n < 1000
        x0 = x1;
        x1 = fp(x0);
        n = n + 1;
    end
end