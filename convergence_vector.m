function y = ConvergenceVector(y0,cns,P_l,toll)

n = length(y0);

%original
y(:,1) = y0;

%first step
i=1;
y(:,i+1) = P_l*y0;

while norm(y(:,i+1)-cns)>=toll
    
    i = i+1;
    y(:,i+1) = P_l*y(:,i);

end

disp('Total iterations: ')
disp(i)


end
