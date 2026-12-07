function y = Katz(y0,W,lmbd_w,beta,nu,max_iter,toll)
n = length(y0);
b = beta*nu;
Q = (1-beta)*W/lmbd_w;
y = zeros(n,1);
y = Q'*y0 + b;
for i = 1:max_iter
    t = y;
    y = Q'*t + b;
    if abs(y-t)<toll
        break
    end
end
disp('Total iterations Katz: ')
disp(i)
end
