function df = daoham_lui(f, x, h, bac)
% Dao ham gan dung xap xi lui bac 1 voi sai so O(h) hoac O(h^2).
% Tai su dung daoham_tien voi buoc -h.
if nargin < 4
    bac = 1;
end
df = daoham_tien(f, x, -h, bac);
end
