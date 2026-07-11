%% Sine-Hénon
% sine映射和厄农映射复合
% 控制参数abc，初始值xyz
function output = MapSineHenon_fun(a, b, c, x0, y0, z0, n)
% abc是控制参数，x0y0z0初始值，n表示迭代次数
% abc的取值范围
% a = 0.3;        b = 1.4;    c = 0.3;    % 控制参数
x = zeros(1,n); y = zeros(1,n); z = zeros(1,n);

x(1) = x0;        y(1) =y0; z(1) = z0;  %初始值
%---------可用的1--------------
%{
% for i = 1:n+1000
%     x(i+1) = a*sin(pi*y(i)) + z(i);
%     y(i+1) = 1 - b*x(i)^2 + z(i);
%     z(i+1) = mod(y(i)+c*x(i), 1);
% end
%}

%---------可用的2--------------
for i = 1:n+1000
%     x(i+1) = a*sin(pi*y(i)) + z(i);
    x(i+1) = mod(a*sin(pi*y(i)) + z(i),1);
    y(i+1) = 1 - b*x(i) + z(i);
    z(i+1) = mod(y(i)+c*x(i), 1);
end

x = x(1002:end);
y = y(1002:end);
z = z(1002:end);

output = [x; y; z];
end
