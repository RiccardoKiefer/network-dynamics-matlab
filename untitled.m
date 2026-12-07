clear
clc

W = [0,1,0,1;
     0,0,1,1;
     1,0,0,1;
     1,1,1,0];

G = digraph(W);
var = [0.1,0.3,0.2,0.2];

d_i = indegree(G);
d_o = outdegree(G);

pi = d_o/sum(d_o);

pi_2 = pi.^2;

a = [0.2,0.3,0.2,0.3];

