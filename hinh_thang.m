function I = hinh_thang(y,h)
I = h/2*(y(1)+2*sum(y(2:end-1))+y(end));
end
