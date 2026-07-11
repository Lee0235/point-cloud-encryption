function x = Logistic_map(x0, u, n)
%初始值，控制参数(3.68,4]，循环次数
x = zeros(1,n);
x(1) = x0;
for i=2:n
    x(i) = u*(x(i-1)-x(i-1)^2);
end
end