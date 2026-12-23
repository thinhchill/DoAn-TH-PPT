function [a, b, r2] = hoiquy_hammu(x, y)
% Hoi quy ham mu y = a * b^x (y > 0)
% Tuyen tinh hoa va goi my_Regress.m (tra ve [a1, a0, r2]).
assert(all(y > 0), 'Hoi quy ham mu y = a*b^x yeu cau moi gia tri y > 0.');
[B, A, r2] = my_Regress(x, log(y));
a = exp(A);
b = exp(B);
end
