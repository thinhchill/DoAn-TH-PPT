function D = dh_trungtam(f,x,h,~)    % luon la O(h^2)
D = (f(x+h)-f(x-h))/(2*h);
end
