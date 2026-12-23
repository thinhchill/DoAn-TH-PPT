function y = TichphanSimpson(fx,a,b,N);
h = (b-a)/(2*N);
sum = 0;
for i = 1:2*N - 1
    temp = a + i*h;
    if (rem(i,2) == 0)
        sum = sum + 2 * fx(temp);
    else 
        sum = sum + 4 * fx(temp);
    end
end
y = h/3 * (fx(a) + fx(b) + sum);
end
