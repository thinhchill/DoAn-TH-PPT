function [a, b, r2] = hoiquy_log(x, y)
% Hoi quy logarit: y = a + b * ln(x) (x > 0)
% Tuyen tinh hoa va goi my_Regress.m (tra ve [a1, a0, r2]).
assert(all(x > 0), 'Hoi quy logarit y = a + b*ln(x) yeu cau moi gia tri x > 0.');
[b, a, r2] = my_Regress(log(x), y);
end
