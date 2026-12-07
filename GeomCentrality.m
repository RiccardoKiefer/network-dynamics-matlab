function y = GeomCentrality(W,lmbd_w,beta,nu,max_iter,toll,d,typestr)

n = length(d);
if  typestr == 'B'
    W = rdivide(W,d');
    lmbd_w = 1;
end  

s = zeros(n,1);
Q = (1-beta)*W/lmbd_w;
for i = 1:max_iter
    t = s;
    s = s + beta*((Q')^(i-1))*nu;

    if abs(s-t)<toll
        break
    end
end
y = s;
disp('Total iterations geometric series: ')
disp(i)
end