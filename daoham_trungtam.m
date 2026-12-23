function df = daoham_trungtam(f, x, h, ~)
% Dao ham gan dung xap xi trung tam bac 1 (sai so O(h^2)).
assert(h ~= 0, 'Buoc h phai khac 0.');
df = (f(x + h) - f(x - h)) / (2*h);
end
