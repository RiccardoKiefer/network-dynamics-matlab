function [W, G] = barbell4n(n)

if mod(n,4) ~= 0 
    disp('Nodes are not multiples of 4 in barbell graph')
    return;
end

%create two complete adjacency matrix
Wt = ones(n/2,n/2) - eye(n/2);
W = zeros(n,n);
W(1:n/2,1:n/2) = Wt;
W(n/2+1:n,n/2+1:n) = Wt;

%join two complete graphs
W(n/2,n/2 + 1) = 1;
W(n/2 + 1,n/2) = 1;

%create barbell graph
G = graph(W);

end