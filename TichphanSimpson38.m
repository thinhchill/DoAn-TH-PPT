function I = TichphanSimpson38(varargin)
% Tich phan gan dung quy tac Simpson 3/8 (ho tro ca ham so va bang du lieu).
% Cach goi 1: I = TichphanSimpson38(fx, a, b, N)
% Cach goi 2: I = TichphanSimpson38(x, y)
if nargin == 4
    fx = varargin{1};
    a  = varargin{2};
    b  = varargin{3};
    N  = varargin{4};
    assert(a ~= b, 'Can [a b] phai khac nhau.');
    assert(N >= 3 && N == round(N) && mod(N, 3) == 0, ...
        'Simpson 3/8 yeu cau N la so nguyen duong chia het cho 3.');
    h = (b - a) / N;
    y = fx(linspace(a, b, N + 1));
elseif nargin == 2
    x = varargin{1}(:)';
    y = varargin{2}(:)';
    N = numel(x) - 1;
    assert(N >= 3 && numel(x) == numel(y), 'Can it nhat 4 diem va x, y cung kich thuoc.');
    h = x(2) - x(1);
    assert(h ~= 0 && all(abs(diff(x) - h) < 1e-9), 'Cac gia tri x phai cach deu.');
    assert(mod(N, 3) == 0, 'Simpson 3/8 yeu cau so doan chia N = length(x)-1 chia het cho 3.');
else
    error('So doi so khong hop le. Dung (fx, a, b, N) hoac (x, y).');
end

s3 = sum(y(2:end-1)) - sum(y(4:3:end-3));
s2 = sum(y(4:3:end-3));
I = (3 * h / 8) * (y(1) + 3*s3 + 2*s2 + y(end));
end
