function [y,t] = convergence_time2(y0,cns,P_l,max_iter,toll)

% tic;
tStart = cputime

y = P_l*y0;

for i = 1:max_iter
    t = y;
    y = P_l*t;
    if norm(y-cns)<toll
        break
    end
end

disp('Total iterations: ')
disp(i)

t = cputime - tStart;
% fprintf('TIC TOC: %g\n', elapsed);

end
