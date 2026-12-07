clear all 
close all 
clc

%adjacency Matrix
W=[0 1 1 1 1 1 0 0 0 0 0 0 0 0; 
   1 0 1 1 1 1 0 0 0 0 0 0 0 0;
   1 1 0 1 1 1 0 0 0 0 0 0 0 0;
   1 1 1 0 1 1 0 0 0 0 0 0 0 0;
   1 1 1 1 0 1 0 0 0 0 0 0 0 0;
   1 1 1 1 1 0 1 0 0 0 0 0 0 0;
   0 0 0 0 0 1 0 1 0 0 0 0 0 0;
   0 0 0 0 0 0 1 0 1 0 0 0 0 0;
   0 0 0 0 0 0 0 1 0 1 1 1 1 1;
   0 0 0 0 0 0 0 0 1 0 0 0 0 0;
   0 0 0 0 0 0 0 0 1 0 0 0 0 0;
   0 0 0 0 0 0 0 0 1 0 0 0 0 0;
   0 0 0 0 0 0 0 0 1 0 0 0 0 0;
   0 0 0 0 0 0 0 0 1 0 0 0 0 0];

%graph
G=graph(W);
n = numnodes(G);

%degree centrality
d = degree(G)'

%W = W' (simmetric)
[z,lmbd_w] = eigs(W,1,'lm');

%if dominanteigen vector is negative
if z < 0
    z = -z;
elseif ~(z>0 | z<0)
        disp('Error. Dominant eigenvector is not positive.')
end

%eigenvector centrality
z_n = (z/norm(z,1))'

%graph is balanced and strongly connected so w/sum(w) is unique invariant distribution
pi = d/sum(d)

P = rdivide(W,d');
%iterative and distributed 
pagerank = PageRank(ones(n,1),P,0.15,ones(n,1),1000,10e-6)'

%iterative
katz = Katz(ones(n,1),W,lmbd_w,0.15,ones(n,1),1000,10e-6)'

%geometric
geom = GeomCentrality(W,lmbd_w,0.15,ones(n,1),1000,10e-6,d,'B')'
