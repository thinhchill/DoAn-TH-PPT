function P = noisuy_newton(x,y)
n = numel(x); d = y;
for k = 2:n
    for i = n:-1:k, d(i) = (d(i)-d(i-1))/(x(i)-x(i-k+1)); end
end
P = d(n);
for k = n-1:-1:1
    P = conv(P,[1 -x(k)]); P(end) = P(end)+d(k);
end
end
