function y = Tichphanhinhthang(fx,a,b,N);
h = (b-a)/N;
sum = 0;
for i = 1: N-1
    temp = a + i*h;
    sum = sum +fx(temp);
end
y = h*0.5*(fx(a)+fx(b)+2*sum);
end