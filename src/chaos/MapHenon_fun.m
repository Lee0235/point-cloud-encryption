%% Hénon map
function output = MapHenon_fun(a, b, x0, y0, n)
% ab是控制参数，x0y0是初始值，n是迭代次数
% a的取值范围是[1.06,1.22]and[1.27,1.29]and[1.31,1.42],b是0.3
x = zeros(1,n+1000);     y = zeros(1,n+1000);
x(1) = x0;          y(1) = y0;

for i=2:n+1000
   x(i) = 1 + y(i-1) - a*x(i)^2;
   y(i) = b*x(i-1 );
end

output = [x(1001:end);y(1001:end)];
end