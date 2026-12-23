function I = Tichphanhinhthang_XY(x, y)
% Tich phan gan dung quy tac hinh thang tu bang du lieu (x, y) cach deu.
x = x(:)';
y = y(:)';
assert(numel(x) >= 2 && numel(x) == numel(y), 'Can it nhat 2 diem va x, y cung kich thuoc.');
h = x(2) - x(1);
assert(h ~= 0 && all(abs(diff(x) - h) < 1e-9), 'Cac gia tri x phai cach deu.');
I = (h / 2) * (y(1) + 2*sum(y(2:end-1)) + y(end));
end
