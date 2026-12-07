function y = PageRank(y0,P,beta,nu,max_iter,toll)
n = length(y0);
b = beta*nu;
Q = (1-beta)*P;
y = zeros(n,1);
y = Q'*y0 + b;
for i = 1:max_iter
    t = y;
    y = Q'*t + b;
    if abs(y-t)<toll
        break
    end
end
disp('Total iterations PageRank: ')
disp(i)
end