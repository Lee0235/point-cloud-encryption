% sine映射和厄农映射复合
function [x,y,z] = SHmap(a,b,c,x0,y0,z0,n)
% 控制参数abc，初始值xyz
% n是迭代次数
% a = 0.3;        b = 1.4;    c = 0.3;    % 控制参数
x = zeros(1,n); y = zeros(1,n); z = zeros(1,n);

x(1) = x0;        y(1) = y0;    z(1) = z0;  %初始值
for i = 1:n
    x(i+1) = a*sin(pi*y(i)) + z(i);
    y(i+1) = cos(1 - b*x(i)^2 + z(i));
    z(i+1) = mod(y(i)+c*x(i), 1);
end

% x = x(1002:end);
% y = y(1002:end);
% z = z(1002:end);

end