%% Sine map
function output = MapSine_fun(a, x0, n)
% a是控制参数，趋势范围（0,1），n是迭代次数
x = zeros(1,n+1000);
x(1) = x0;

for i=2:n+1000
    x(i) = a*sin(pi*x(i-1));
end
output = x(1001:end);
end