function [a,b] = hq_tuyentinh(x,y)   % y = a + b*x
n = numel(x);
b = (n*sum(x.*y)-sum(x)*sum(y))/(n*sum(x.^2)-sum(x)^2);
a = mean(y) - b*mean(x);
end
