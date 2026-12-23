function result = NewtonForm(xa,da,x);
n = length(xa);
result = da(n);
for i = n-1:-1:1
    result = result .* (x - xa(i))+da(i);
end
end
