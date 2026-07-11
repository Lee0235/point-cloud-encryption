%% 李指数分析，非积分形式

%% Sine-Henon级联映射李指数
%=======测试a=========
%{ 
clear,close all,clc;

N=1000;
a = 0:0.1:8;
b = 1.4;  %参数范围0-1.4
c = 2.1; %参数
% b = 1:0.02:8;
na=length(a);
LE1=zeros(na,1);
LE2=zeros(na,1);
LE3=zeros(na,1);

x=0.08;%初始值
y=0.8;
z=-6.2;

for i=1:na
    LCEvector = zeros(3,1);
    Q=eye(3);
    for j=1:N
        xprev=x;
        yprev=y;
        zprev=z;
        x = a(i)*sin(pi*yprev) + zprev;    % 混沌系统
        y = 1 - b*xprev + zprev;
%         y = 1 - atan(b)*xprev + zprev;
        z = mod(yprev + c*xprev,1);
            
%         Ji = [0,0,a*cos(pi*y); 0,-2*a*x+1,0; 1+c(i),0,0];   % 每一列分别是xyz求导结果
        Ji = [0, a(i)*cos(pi*y)*pi, 1; b, 0, 1; c, 1, 0];
        B=Ji*Q;
        [Q,R]=qr(B);
        LCEvector = LCEvector+log(diag(abs(R))); 
    end
    LE = LCEvector/N; 
    LE1(i) = LE(1); 
    LE2(i) = LE(2);
    LE3(i) = LE(3);
end

figure
plot(a,LE1,'g-'); hold on
plot(a,LE2,'b-'); hold on
plot(a,LE3,'r-'); hold on 
plot([0 8],[0 0],'k--','linewidth',1)
xlabel('a');
ylabel('Lyapunov exponent');
legend('\lambda1','\lambda2','\lambda3');
%}

%=======测试b=========
%{
clear,close all,clc;

N=1000;
a = 1.8;
b = 0:0.02:8;  %参数范围0-1.4
c = 2.1; %参数
% b = 1:0.02:8;
na=length(b);
LE1=zeros(na,1);
LE2=zeros(na,1);
LE3=zeros(na,1);

x=0.08;%初始值
y=0.8;
z=-0.1;

for i=1:na
    LCEvector = zeros(3,1);
    Q=eye(3);
    for j=1:N
        xprev=x;
        yprev=y;
        zprev=z;
        x = mod(a*sin(pi*yprev) + zprev,1);    % 混沌系统
        y = 1 - b(i)*xprev + zprev;
%         y = 1 - atan(b)*xprev + zprev;
        z = mod(yprev + c*xprev,1);
            
%         Ji = [0,0,a*cos(pi*y); 0,-2*a*x+1,0; 1+c(i),0,0];   % 每一列分别是xyz求导结果
        Ji = [0, a*cos(pi*y)*pi, 1; b(i), 0, 1; c, 1, 0];
        B=Ji*Q;
        [Q,R]=qr(B);
        LCEvector = LCEvector+log(diag(abs(R))); 
    end
    LE = LCEvector/N; 
    LE1(i) = LE(1); 
    LE2(i) = LE(2);
    LE3(i) = LE(3);
end

figure
plot(b,LE1,'g-'); hold on
plot(b,LE2,'b-'); hold on
plot(b,LE3,'r-'); hold on 
plot([0 8],[0 0],'k--','linewidth',1)
xlabel('b');
ylabel('Lyapunov exponent');
legend('\lambda1','\lambda2','\lambda3');
%}

%=======测试c=========
%{
clear,close all,clc;

N=1000;
a = 1.4;
b = 1.4;  %参数范围0-1.4
c = 0:0.02:8; %参数
na=length(c);
LE1=zeros(na,1);
LE2=zeros(na,1);
LE3=zeros(na,1);

x=0.08;%初始值
y=0.8;
z=-0.1;

for i=1:na
    LCEvector = zeros(3,1);
    Q=eye(3);
    for j=1:N
        xprev=x;
        yprev=y;
        zprev=z;
        x = mod(a*sin(pi*yprev) + zprev,1);    % 混沌系统
        y = 1 - b*xprev + zprev;
%         y = 1 - atan(b)*xprev + zprev;
        z = mod(yprev + c(i)*xprev,1);
            
%         Ji = [0,0,a*cos(pi*y); 0,-2*a*x+1,0; 1+c(i),0,0];   % 每一列分别是xyz求导结果
        Ji = [0, a*cos(pi*y)*pi, 1; b, 0, 1; c(i), 1, 0];
        B=Ji*Q;
        [Q,R]=qr(B);
        LCEvector = LCEvector+log(diag(abs(R))); 
    end
    LE = LCEvector/N; 
    LE1(i) = LE(1); 
    LE2(i) = LE(2);
    LE3(i) = LE(3);
end

figure
plot(c,LE1,'g-'); hold on
plot(c,LE2,'b-'); hold on
plot(c,LE3,'r-'); hold on 
plot([0 8],[0 0],'k--','linewidth',1)
xlabel('c');
ylabel('Lyapunov exponent');
legend('\lambda1','\lambda2','\lambda3');
%}

%% Henon 李指数
%{
clc;close all;clear all 
N = 1000; 
a = (0:0.001:1.4)'; 
b = 0.3; 
na = length(a); 
LE1 = zeros(na,1); 
LE2 = zeros(na,1); 
x = 0.2; y = 0.3; 
for i=1:na 
    LCEvector = zeros(2,1); 
    Q = eye(2); 
    for j=1:N 
        xprev = x; 
        yprev = y; 
        x = 1-a(i)*xprev*xprev+yprev; 
        y = b*xprev; 
        Ji = [-2*a(i)*x,1;b 0];
        B = Ji*Q;
        [Q,R] = qr(B); 
        LCEvector = LCEvector+log(diag(abs(R))); 
%         LE = LCEvector/N; 
    end 
    LE = LCEvector/N; 
        LE1(i) = LE(1); 
        LE2(i) = LE(2); 
end 
 
figure(1) 
plot(a,LE1,'g','linewidth',1) ;
hold on 
plot(a,LE2,'b','linewidth',1);  
set(gca,'XLim',[0 1.4]);
set(gca,'YLim',[-2 1]);
legend('\lambda1','\lambda2');
hold on
plot([0 1.4],[0 0],'k--','linewidth',1)
hold off 
xlabel('a');ylabel('LE');
set(gca,'fontsize',10)
%}
%% Sin映射李指数
%{
clear all;clc;close all
u=0:0.001:1;p=100;k=length(u);
for n=1:k 
    for m=2:p
        x(1,n)=0.1;
          x(m,n)=u(n)*sin(pi*x(m-1,n));
    end
end

for r=1:k 
   for h=2:p 
       A{1,r}=[pi*u(r)*cos(pi*x(1,r))];
       A{h,r}=[pi*u(r)*cos(pi*x(h,r))]*A{h-1,r}; 
   end
end

for t=1:k  
    vv(:,t)=eig(A{p,t});
     v=abs(vv);
    LE1=1/p*log(v);
end
plot(u,LE1,'g');
%}