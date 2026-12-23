function ketqua = lagrange(xa,ya,x);

n = length(xa);
sum = 0;
for i = 1: n
    prod = ya(i);
    for j = 1:n
        if(j ~= i)
            prod = prod .* ((x-xa(j)) / (xa(i)-xa(j)));
        end 
    end
    sum = sum + prod;
end
ketqua = sum;
end