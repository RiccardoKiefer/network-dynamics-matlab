clear all
close all 
clc

k = 3;
for n = 4:4:400
    
    [W,G]=barbell4n(n);
    
    x0 = zeros(n,1);
    y0 = zeros(n,1);
    
    %node initialization slow
    x0(n/2 +1:n)=1;
    %node initialization fast
    y0(2:2:n)=1;

    %invariant distribution  
    d = degree(G)';
    pi = d/sum(d);

    %consensus
    cns = (pi*x0)*ones(n,1);

    %lazy matrix
    P = rdivide(W,d');
    P_l = (eye(n)+P)/2;

    [~,t1(n-k)] = convergence_time(x0,cns,P_l,10e-4);
    [~,t2(n-k)] = convergence_time(y0,cns,P_l,10e-4);

    k = k+3;

end

filename2='ConvergenceTime4.mat'
save(filename2)



