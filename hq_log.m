function [a,b] = hq_log(x,y)         % y = a + b*ln(x)
assert(all(x>0),'Can x > 0.');
[a,b] = hq_tuyentinh(log(x),y);
end
