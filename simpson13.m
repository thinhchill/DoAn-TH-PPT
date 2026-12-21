function I = simpson13(y,h)
assert(mod(numel(y)-1,2)==0,'Simpson 1/3 can N chan.');
I = h/3*(y(1)+4*sum(y(2:2:end-1))+2*sum(y(3:2:end-2))+y(end));
end
