function [c,n] = chiadoi(fx,a,b,saiso)
e = abs(b-a);
n = 0;
    while e >= saiso
        c = (a+b)/2;
        n = n+1;
        if fx(c) == 0
            break;
        end
        if fx(c)*fx(a) < 0
            b = c;
        else
            a = c;
        end
        e = b-a;
    end
end
