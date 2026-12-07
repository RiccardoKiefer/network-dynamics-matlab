clear all
close all
clc

results_file = "ConvergenceTime4.mat";
if ~isfile(results_file)
    results_file = fullfile(fileparts(mfilename('fullpath')), "results", results_file);
end
load(results_file)

%polinomial fit
x = 4:4:400;
[p,S] = polyfit(x,t1,2);
[f,delta] = polyval(p,x,S);


%plot settings
hold on
scatter(x,t1,20,'b')
scatter(x,t2,20,'o')
plot(x,f,'r--',LineWidth=1.5)
plot(x,f+2*delta,'m--',x,f-2*delta,'m--')
title('Convergence Time to Consensus in Barbell Graph')
xlabel('Nodes')
ylabel('Convergence time (s)')
legend('Slow convergence initialization','Fast convergence initialization','2nd Degree Polyfit','95% Prediction Interval')


