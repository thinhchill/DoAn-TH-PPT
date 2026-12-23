function df = daoham_tien(f, x, h, bac)
% Dao ham gan dung xap xi tien bac 1 voi sai so O(h) hoac O(h^2).
if nargin < 4
    bac = 1;
end
assert(h ~= 0, 'Buoc h phai khac 0.');
if bac == 1
    df = (f(x + h) - f(x)) / h;
elseif bac == 2
    df = (-f(x + 2*h) + 4*f(x + h) - 3*f(x)) / (2*h);
else
    error('Bac sai so chi ho tro 1 (O(h)) hoac 2 (O(h^2)).');
end
end
