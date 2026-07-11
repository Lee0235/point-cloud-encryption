%% 复合混沌分岔图
% {
%------画b的分岔图---------
clear
close all
vectorSize = 100;
x = zeros(1,vectorSize);
y = zeros(1,vectorSize);
z = zeros(1,vectorSize);
x(1) = 1.21;
y(1) = 0.1;
z(1) = 0.1;

a = 3.8;
b = 1.4;  %参数范围0-1.4
c = 4.3; %参数

% %------------可用1------------
% figure
% for b = 0:0.05:10
%     for i=2:vectorSize 
%     x(i+1) = a*sin(pi*y(i)) + z(i);
%     y(i+1) = 1 - b*x(i)^2 + z(i);
%     z(i+1) = mod(y(i)+c*x(i), 1);        
%     end
%     plot(b,x,'r.')
%     hold on
% end
% xlabel('b');    ylabel('x')
% 
% figure
% for b = 0:0.05:10
%     for i=2:vectorSize
%     x(i+1) = a*sin(pi*y(i)) + z(i);
%     y(i+1) = 1 - b*x(i)^2 + z(i);
%     z(i+1) = mod(y(i)+c*x(i), 1);        
%     end
%     plot(b,y,'b.')
%     hold on
% end
% xlabel('b');    ylabel('y')
% 
% figure
% for b = 0:0.05:10
%     for i=2:vectorSize
%     x(i+1) = a*sin(pi*y(i)) + z(i);
%     y(i+1) = 1 - b*x(i)^2 + z(i);
%     z(i+1) = mod(y(i)+c*x(i), 1);        
%     end
%     plot(b,z,'g.')
%     hold on
% end
% xlabel('b');    ylabel('z')
%----------------------------
% for b = 0:0.05:10
%     for i=2:vectorSize
%     x(i+1) = a*sin(pi*y(i)) + z(i);
%     y(i+1) = mod(1 - b*x(i)^2 + z(i),1);
%     z(i+1) = y(i)+c*x(i);        
%     end
%     plot(b,y,'b.')
%     hold on
% end
% ------------可用2------------
a = 1.2;
figure
for b = 0:0.02:10
    for i=2:vectorSize+500
    x(i+1) = mod(a*sin(pi*y(i)) + z(i),1);
    y(i+1) = 1 - b*x(i) + z(i);
    z(i+1) = mod(y(i)+c*x(i), 1);        
    end
    x = x(501:end);
    plot(b,x,'r.','MarkerSize',0.5)
    hold on
end
xlabel('b');    ylabel('x')

figure
for b = 0:0.02:10
    for i=2:vectorSize+500
    x(i+1) = mod(a*sin(pi*y(i)) + z(i),1);
    y(i+1) = 1 - b*x(i) + z(i);
    z(i+1) = mod(y(i)+c*x(i), 1);        
    end
    y = y(501:end);
    plot(b,y,'b.','MarkerSize',0.5)
    hold on
end
xlabel('b');    ylabel('y')

figure
for b = 0:0.02:10
    for i=2:vectorSize+500
    x(i+1) = mod(a*sin(pi*y(i)) + z(i),1);
    y(i+1) = 1 - b*x(i) + z(i);
    z(i+1) = mod(y(i)+c*x(i), 1);        
    end
    z = z(501:end);
    plot(b,z,'g.','MarkerSize',0.5)
    hold on
end
xlabel('b');    ylabel('z')

%------------可用3-----------
% figure
% for a = 0:0.05:10
%     for i=2:vectorSize+500
%     x(i+1) = atan(a)*sin(pi*y(i)) + z(i);
%     y(i+1) = 1 - x(i) + z(i);
%     z(i+1) = mod(y(i)+c*x(i), 1);        
%     end
%     x = x(501:end);
%     plot(a,x,'r.','MarkerSize',0.5)
%     hold on
% end
% xlabel('b');    ylabel('x')
% 
% figure
% for a = 0:0.05:10
%     for i=2:vectorSize+500
%     x(i+1) = atan(a)*sin(pi*y(i)) - z(i);
%     y(i+1) = 1 - x(i) + z(i);
%     z(i+1) = mod(y(i)+c*x(i), 1);        
%     end
%     y = y(501:end);
%     plot(a,y,'b.','MarkerSize',0.5)
%     hold on
% end
% xlabel('b');    ylabel('y')
% 
% figure
% for a = 0:0.05:10
%     for i=2:vectorSize+500
%     x(i+1) = atan(a)*sin(pi*y(i)) + z(i);
%     y(i+1) = 1 - x(i) + z(i);
%     z(i+1) = mod(y(i)+c*x(i), 1);        
%     end
%     z = z(501:end);
%     plot(a,z,'g.','MarkerSize',0.5)
%     hold on
% end
% xlabel('b');    ylabel('z')
%----------------------------

%%
% 画a的分岔图 
clear,close all

vectorSize = 100;
x = zeros(1,vectorSize);
y = zeros(1,vectorSize);
z = zeros(1,vectorSize);
x(1) = 1.21;
y(1) = 0.1;
z(1) = 0.1;

a = 3.8;
b = 1.8;  %参数范围0-1.4
c = 4.3; %参数
% {
%------------可用1------------
figure
for b = 0:0.05:10
    for i=2:vectorSize
    x(i+1) = a*sin(pi*y(i)) + z(i);
    y(i+1) = 1 - b*x(i)^2 + z(i);
    z(i+1) = mod(y(i)+c*x(i), 1);        
    end
    plot(b,x,'r.')
    hold on
end
xlabel('b');    ylabel('x')

figure
for b = 0:0.05:10
    for i=2:vectorSize
    x(i+1) = a*sin(pi*y(i)) + z(i);
    y(i+1) = 1 - b*x(i)^2 + z(i);
    z(i+1) = mod(y(i)+c*x(i), 1);        
    end
    plot(b,y,'b.')
    hold on
end
xlabel('b');    ylabel('y')

figure
for b = 0:0.05:10
    for i=2:vectorSize
    x(i+1) = a*sin(pi*y(i)) + z(i);
    y(i+1) = 1 - b*x(i)^2 + z(i);
    z(i+1) = mod(y(i)+c*x(i), 1);        
    end
    plot(b,z,'g.')
    hold on
end
xlabel('b');    ylabel('z')
% ----------------------------
for b = 0:0.05:10
    for i=2:vectorSize
    x(i+1) = a*sin(pi*y(i)) + z(i);
    y(i+1) = mod(1 - b*x(i)^2 + z(i),1);
    z(i+1) = y(i)+c*x(i);        
    end
    plot(b,y,'b.')
    hold on
end
%------------可用2------------
%}

%% ------------c的分岔图----------

%% % sine分岔图
%{
clc,clear
a=0:2e-2:4; %参数范围取0-4之间
x=0.4*ones(1,length(a)); %初始值
N1=400;
N2=100;
f=zeros(N1+N2,length(a));

for i=1:N1+N2
    x=a.*sin(pi.*x);%sine map
%     x=a.*x.*(1-x);  %logistic
	f(i,:)=x;
end
f=f(N1+1:end,:);
figure,plot(a,f,'b.','MarkerSize',0.5)
grid on

xlabel('\mu'),ylabel('x_n');  
%}

%% Sine Map分岔图
%{
clc,clear
a=0:2e-2:4; %参数范围取0-4之间
x=0.4*ones(1,length(a)); %初始值
N1=400;
N2=100;
f=zeros(N1+N2,length(a));

for i=1:N1+N2
    x=a.*sin(pi.*x);%sine map
%     x=a.*x.*(1-x);  %logistic
	f(i,:)=x;
end
f=f(N1+1:end,:);
figure,plot(a,f,'b.','MarkerSize',0.5)
grid on

xlabel('\mu'),ylabel('x_n');  
%}

%% Henon
%{
% x(n+1)=1+y(n)-a*x(n)^2
% y(n+1)=b*x(n)
% Henon系统
clc,clear,close all
hold on

fx=@(x,y,a)1+y-a.*x.^2;
fy=@(x,b)b.*x;
a=0:.002:1.4;b=0.3;
x=0;y=0;

for n=1:800 
    lx=x;
    ly=y;
    x=fx(lx,ly,a);
    y=fy(lx,b);
    if n>100 % 稳定后开始绘图 
        plot(a,y,'b.','MarkerSize',1);
        drawnow
    end
end
%}