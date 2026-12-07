x = linspace(0,1,100);
x_b = (x(1:99));

n = length(x_b);
step = 1/length(n);

q = 1/2;
p = 1-q;
tar = 1;

inc = zeros(tar+1,1);
inc(1)=x_b(end);

for k = 1:tar
    inc(k+1) = q^k;
%     par(k) = partition(x_b,inc,k,step)

end
  
