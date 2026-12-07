close all
clear all 
clc

W = [0 1 1 1 1 0 0 0 0 0 0;
     1 0 1 1 1 0 0 0 0 0 0;
     1 1 0 1 1 0 0 0 0 0 0;
     1 1 1 0 1 1 0 0 0 0 0;
     1 1 1 1 0 1 0 0 0 0 0;
     0 0 0 1 1 0 1 1 0 0 0;
     0 0 0 0 0 1 0 1 1 1 1;
     0 0 0 0 0 1 1 0 1 1 1;
     0 0 0 0 0 0 1 1 0 1 1;
     0 0 0 0 0 0 1 1 1 0 1;
     0 0 0 0 0 0 1 1 1 1 0];


beta1 = 0.1;
beta2 = 0.2;

M1 = generatematrix(beta1,W,100000,10e-6);
M2 = generatematrix(beta2,W,100000,10e-6);

m1 = diag(M1)';
m2 = diag(M2)';

z1 = sum(M1);
z2 = sum(M2);

kp1 = z1.^2./m1;
kp2 = z2.^2./m2;
