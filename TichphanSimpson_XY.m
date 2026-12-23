function I = TichphanSimpson_XY(x, y)
% Tich phan gan dung quy tac Simpson 1/3 tu bang du lieu (x, y) cach deu.
x = x(:)';
y = y(:)';
N = numel(x) - 1;
assert(N >= 2 && numel(x) == numel(y), 'Can it nhat 3 diem va x, y cung kich thuoc.');
h = x(2) - x(1);
assert(h ~= 0 && all(abs(diff(x) - h) < 1e-9), 'Cac gia tri x phai cach deu.');
assert(mod(N, 2) == 0, 'Simpson 1/3 yeu cau so doan chia N = length(x)-1 la so chan.');
I = (h / 3) * (y(1) + 4*sum(y(2:2:end-1)) + 2*sum(y(3:2:end-2)) + y(end));
end
