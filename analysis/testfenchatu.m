% %%
% % close all
% vectorSize = 20;
% x = zeros(1,vectorSize);
% x(1) = 1.21;
% key = 3.59;
% for i=2:vectorSize
%     x(i)=cos(key*cos(x(i-1))^-1);
% end
% % figure,plot(x,'r.')
% figure,plot(x)
% %% 测试切比雪夫分岔图，测试控制参数取值范围
% vectorSize = 100;
% x = zeros(1,vectorSize);
% x(1) = 1.21;
% for key = 0:0.01:6
%     for i=2:vectorSize
%         x(i)=cos(key*cos(x(i-1))^-1);
%     end
%     plot(key,x,'b.')
%     hold on
% end
% %% 测试切比雪夫分岔图，测试初值取值范围
% % sine映射控制参数取值没有特殊要求，且随控制参数的整的序列值增大
% vectorSize = 100;
% x = zeros(1,vectorSize);
% key = 3.59;
% for a = 0.1:0.1:6
%     x(1) = a;
%     for i=2:vectorSize
%         x(i)=cos(key*cos(x(i-1))^-1);
%     end
%     plot(a,x,'b.')
%     hold on
% end
% 
% %% sine映射
% % close all
% 
% n = 20;
% x = zeros(1, n);    x(1) = 1.32;
% mu = 3.21;
% 
% for i = 2:n
%     %         x(i)  = mu*sin(pi*x(i-1))+rand(1);
%     x(i)  = (mu/4)*sin(pi*x(i-1));
% end
% figure,plot(x)
% 
% %% 测试sine分岔图
% % xi = (mu/4)*sin(pi*xi-1),mu\in(0,4]
% close all
% vectorSize = 100;
% x = zeros(1,vectorSize);
% x(1) = 0.1;
% figure
% for mu = 0.1:0.01:4
%     for i = 2:vectorSize
% %         x(i)  = mu*sin(pi*x(i-1))+rand(1);
%         x(i)  = (mu/4)*sin(pi*x(i-1));
%     end
%     plot(mu,x,'b.')
%     hold on
% end
% 
% %% 厄农映射
% % 控制参数ab，初值xy，a = 1.4， b = 0.3时有最大李指数
% % close all
% clear
% n = 20;
% x = zeros(1,n);     y = zeros(1,n);
% x(1) = 0.1;
% y(1) = 0.11;
% 
% a = 1.4;
% b = 0.3;
% 
% for i = 1:n
%    x(i+1) = 1 - a*x(i)^2 + y(i);
%    y(i+1) = b*x(i);
% end
% 
% % plot(x,'b.')
% % figure,plot(y,'b.')
% figure,plot(x)
% figure,plot(y)
% 
% %% sine映射和厄农映射复合
% % 控制参数abc，初始值xyz
% % close all
% clear
% n = 20000;   % 迭代次数
% x = zeros(1,n); y = zeros(1,n); z = zeros(1,n);
% a = 0.3;        b = 1.4;    c = 0.3;    % 控制参数
% x(1) = 0.11;        y(1) = 0.1; x(1) = 0.1;  %初始值
% for i = 1:n+1000
%     x(i+1) = a*sin(pi*y(i)) + z(i);
%     y(i+1) = 1 - b*x(i)^2 + z(i);
%     z(i+1) = mod(y(i)+c*x(i), 1);
% end
% % for i = 1:n
% %     x(i+1) = mod(a*sin(pi*y(i)) + z(i), 1);
% %     y(i+1) = mod(1 - b*x(i)^2 + abs(z(i)), 1);
% %     z(i+1) = mod(y(i)+c*x(i), 1);
% % end
% 
% % figure,plot(x,'b.')
% % figure,plot(y,'b.')
% % figure,plot(z,'b.')
% 
% % figure,plot(x)
% % figure,plot(y)
% % figure,plot(z)
% x = x(1001:end);
% y = y(1001:end);
% z = z(1001:end);
% %%
% clear all;  clc;    close all
% 
% u=0:0.001:1;p=100;k=length(u);%参数范围
% for n=1:k 
%     for m=2:p
%         x(1,n)=0.1;
%         x(m,n)=u(n)*sin(pi*x(m-1,n)); %混沌映射公式
%     end
% end
% 
% for r=1:k 
%    for h=2:p 
%        A{1,r}=[pi*u(r)*cos(pi*x(1,r))];
%        A{h,r}=[pi*u(r)*cos(pi*x(h,r))]*A{h-1,r}; 
%    end
% end
% 
% for t=1:k  
%     vv(:,t)=eig(A{p,t});
%      v=abs(vv);
%     LE1=1/p*log(v);
% end
% plot(u,LE1,'g');
% 
% %% 复合混沌李指数
% clc;close all;clear all 
% N = 1000; 
% 
% a = 0:0.1:5;
% b = 1.4;  %参数范围0-1.4
% c = 0.3; %参数
% 
% nb = length(a); 
% LE1 = zeros(nb,1); 
% LE2 = zeros(nb,1); 
% x = 0.2; y = 0.3; z = 0.4;
% for i=1:nb 
%     LCEvector = zeros(3,1); 
%     Q = eye(3); 
%     for j=1:N 
%         xprev = x; 
%         yprev = y; 
%         zprev = z; 
%         
%         x = a*sin(pi*yprev) + zprev;     %对应混沌映射公式x
%         y = 1-b(i)*xprev*xprev+zprev; %对应混沌映射公式y
%         z = yprev + c*xprev;        %对应混沌映射公式z
%         
%         Ji = [a*cos(pi*y),pi,1; -2*b(i),1,0; 1,c ,0]; %分别对应公式求导
%         B = Ji*Q;
%         [Q,R] = qr(B); 
%         LCEvector = LCEvector+log(diag(abs(R))); 
% %         LE = LCEvector/N; 
%     end 
%     LE = LCEvector/N; 
%         LE1(i) = LE(1); 
%         LE2(i) = LE(2); 
% end 
%  
% figure(1) 
% plot(a,LE1,'g','linewidth',1) ;
% hold on 
% plot(a,LE2,'b','linewidth',1);  
%  set(gca,'XLim',[0 1.4]);
%  set(gca,'YLim',[-2 1]);
% legend('\lambda1','\lambda2');
% hold on
% plot([0 1.4],[0 0],'k--','linewidth',1)
% hold off 
%  xlabel('a');ylabel('LE');
%  set(gca,'fontsize',10)
%  
%% 复合混沌分岔图
clear
% close all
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

%% 李指数分析
clear all;
close
clc;

N=1000;
a = 3.8;
b = 1.4;  %参数范围0-1.4
c = 0:0.02:4; %参数
% v=0.6;
% h=0:0.01:2;
% na=length();
na=length(c);
LE1=zeros(na,1);
LE2=zeros(na,1);
LE3=zeros(na,1);
% LE4=zeros(na,1);

x=0.08;%初始值
y=0.8;
z=-6.2;
w=-0.62;

for i=1:na
%     LCEvector = zeros(4,1);
%     Q=eye(4);
    LCEvector = zeros(3,1);
    Q=eye(3);
    for j=1:N
        xprev=x;
        yprev=y;
        zprev=z;
%         wprev=w;
%         x=xprev+(h(i)^v/gamma(1+v))*(-xprev+2*sin(xprev)+sin(yprev)-9*sin(zprev)+2*sin(wprev));
%         y=yprev+(h(i)^v/gamma(1+v))*(-yprev-9*sin(xprev)+2*sin(yprev)+sin(zprev)-9*sin(wprev));
%         z=zprev+(h(i)^v/gamma(1+v))*(-zprev+sin(xprev)-9*sin(yprev)+2*sin(zprev)+sin(wprev));
%         w=wprev+(h(i)^v/gamma(1+v))*(-wprev-9*sin(xprev)+sin(yprev)-9*sin(zprev)+2*sin(wprev));
        x = a*sin(pi*yprev) + zprev;
        y = 1 - b*xprev^2 + zprev;
        z = mod(yprev + c(i)*xprev,1);
            
%       Ji=[0,0,0,(h(i)^v*(2*cos(x) - 1))/gamma(v + 1) + 1;0,0,(h(i)^v*(2*cos(y) - 1))/gamma(v + 1) + 1,0;0,(h(i)^v*(2*cos(z) - 1))/gamma(v + 1) + 1,0,0;(h(i)^v*(2*cos(w) - 1))/gamma(v + 1) + 1,0,0,0]; %对x,y求导
%         Ji=[0,0,0,(h^v(i)*(2*cos(x) - 1))/gamma(v(i) + 1) + 1;0,0,(h^v(i)*(2*cos(y) - 1))/gamma(v(i) + 1) + 1,0;0,(h^v(i)*(2*cos(z) - 1))/gamma(v(i) + 1) + 1,0,0;(h^v(i)*(2*cos(w) - 1))/gamma(v(i) + 1) + 1,0,0,0]; %对x,y求导
        Ji = [0,0,a*cos(pi*y); 0,-2*a*x+1,0; 1+c(i),0,0];
        B=Ji*Q;
        [Q,R]=qr(B);
        LCEvector = LCEvector+log(diag(abs(R))); 
    end
    LE = LCEvector/N; 
    LE1(i) = LE(1); 
    LE2(i) = LE(2);
    LE3(i) = LE(3);
%     LE4(i) = LE(4);
end
figure(1)

plot(c,LE1,'g-',b,LE2,'b-',c,LE3,'r-');
xlabel('c');
ylabel('Lyapunov exponent');
legend('X','Y','Z');
box off;