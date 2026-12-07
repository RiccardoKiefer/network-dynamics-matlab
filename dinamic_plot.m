function v = dinamic_plot(y_s,G)

n = length(y_s(:,1));
m = length(y_s(1,:));
i=1;
f1 = figure('Name','Convergence to consensus','NumberTitle','off');
v = VideoWriter('slowconvergence.avi','Uncompressed AVI');
open(v);


color = zeros(n,3);
color(:,2)=0.3*ones(n,1);

for k = 1:n
    if y_s(k,i) > 0 
        color(k,1)=y_s(k,i);
    else
        color(k,3)=abs(y_s(k,i));
    end
end

%initial graph
figure(f1);
M(i) = getframe(f1);
writeVideo(v,M(i));
plot(G,'NodeColor',color,'MarkerSize',5,NodeLabel=[])

for i = 2:m
    %dinamic plotting
    for k = 1:n
        if y_s(k,i) > 0 
            color(k,1)=y_s(k,i);
        else
            color(k,3)=abs(y_s(k,i));
        end
    end
    figure(f1);
    M(i) = getframe(f1);
    M(i) = getframe(f1);
    writeVideo(v,M(i));
    plot(G,'NodeColor',color,'MarkerSize',5,NodeLabel=[])

  
end

close(v);

end
