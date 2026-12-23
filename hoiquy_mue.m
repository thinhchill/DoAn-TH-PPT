function [a, b, r2] = hoiquy_mue(x, y)
% Hoi quy ham mu e: y = a * exp(b*x) (y > 0)
% Tuyen tinh hoa va goi my_Regress.m (tra ve [a1, a0, r2]).
assert(all(y > 0), 'Hoi quy mu e y = a*e^(bx) yeu cau moi gia tri y > 0.');
[b, A, r2] = my_Regress(x, log(y));
a = exp(A);
end
