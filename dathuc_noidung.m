function P = dathuc_noidung(xa, ya, phuongphap)
% Tra ve vector he so da thuc noi suy P theo bac giam dan (dung voi polyval)
% Su dung bang ty hieu tu dividedDifference.m cho phuong phap Newton.
xa = xa(:)';
ya = ya(:)';
n = numel(xa);
assert(n >= 1 && n == numel(ya), 'x va y phai co cung so phan tu.');
assert(numel(unique(xa)) == n, 'Cac gia tri x khong duoc trung nhau.');

if nargin < 3
    phuongphap = 'newton';
end

switch lower(phuongphap)
    case 'newton'
        d = dividedDifference(xa, ya);
        P = d(n);
        for k = n-1:-1:1
            P = conv(P, [1, -xa(k)]);
            P(end) = P(end) + d(k);
        end
    case 'lagrange'
        P = zeros(1, n);
        for i = 1:n
            L = 1;
            for j = 1:n
                if j ~= i
                    L = conv(L, [1, -xa(j)]) / (xa(i) - xa(j));
                end
            end
            P = P + ya(i) * L;
        end
    otherwise
        error('Phuong phap khong hop le. Chon ''newton'' hoac ''lagrange''.');
end
end
