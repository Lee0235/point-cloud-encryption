function [x y z]=fodhnn3_f(x0,y0,z0,h,v,m)
% x0=0.08;
% y0=0.8;
% z0=-6.2;
% v=0.6;
% h=0.05;
%m是循环次数
x(1)=x0;
y(1)=y0;
z(1)=z0;

for i=2:m
    x(i)=x(i-1)+(h^v/gamma(1+v))*(-x(i-1)+2*sin(x(i-1))+sin(y(i-1))-9*sin(z(i-1)));
    y(i)=y(i-1)+(h^v/gamma(1+v))*(-y(i-1)-9*sin(x(i-1))+2*sin(y(i-1))+sin(z(i-1)));
    z(i)=z(i-1)+(h^v/gamma(1+v))*(-z(i-1)+sin(x(i-1))-9*sin(y(i-1))+2*sin(z(i-1)));
end

