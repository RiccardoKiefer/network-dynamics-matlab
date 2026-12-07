function [y,t] = convergence_time(y0,cns,P_l,toll)

tic;

y = P_l*y0;
i=1;

while norm(y-cns)>=toll
    y = P_l*y;
    i = i+1;
end

disp('Total iterations: ')
disp(i)

t = toc;

end
