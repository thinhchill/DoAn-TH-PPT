function I = simpson38(y,h)
N = numel(y)-1; assert(mod(N,3)==0,'Simpson 3/8 can N chia het cho 3.');
w = 3*ones(1,N+1); w(1:3:end) = 2; w([1 end]) = 1;
I = 3*h/8*sum(w.*y(:)');
end
