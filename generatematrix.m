function M = generatematrix(beta,W,max_iter,toll)

n = length(W(1,:));
W = beta*W;
S = zeros(n);

for i = 1:max_iter
    T = S;
    S = S + W^(i-1);
    if norm(S-T)<toll
        break;
    end
end
M = S;

