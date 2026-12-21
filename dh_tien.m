function D = dh_tien(f,x,h,bac)
if bac == 1, D = (f(x+h)-f(x))/h;
else, D = (-f(x+2*h)+4*f(x+h)-3*f(x))/(2*h); end
end
