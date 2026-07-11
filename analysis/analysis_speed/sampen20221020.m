clear all;%Logistic对比
k0=0:0.001:50;  % u的范围
N=100;%每个参数迭代次数
A=pi;
a=3141.65;
for j=1:length(k0)
    k=k0(j);
    AOG(1)=0.3503;      % 初始值
    AOG_Li_Log(1)=0.6564;   % 初始值
    AOG_LT(1)=0.1;  % 先不管
    AOG_Tent(1)=0.1;
    AOG_LOG(1)=0.1;
    for ii=1:N
%         AOG(ii+1)=(sin(k*(asin((AOG_Li_Log(ii))^0.5))))^2;;%迭代方程 自己混沌系统，ii是xy
%         AOG_Li_Log(ii+1)=4*AOG(ii)*(1-AOG(ii));	%迭代方程 自己混沌系统
        AOG(ii+1) = a*sin(pi*y(i)) + z(i);
        AOG_Li_Log(ii+1) = 1 - b*x(i)^2 + z(i);
        z(i+1) = mod(y(i)+c*x(i), 1);
        if AOG_LT(ii)<0.5
            AOG_LT(ii+1)=4*k*AOG_LT(ii)*(1-k*AOG_LT(ii));
        else
            AOG_LT(ii+1)=4*k*(1-AOG_LT(ii))*(1-k*(1-AOG_LT(ii)));
        end
        AOG_LOG(ii+1)=4*k*AOG_LOG(ii)*(1-AOG_LOG(ii));%logistic
        %% tent
        %迭代方程
        if AOG_Tent(ii)<0.5
            AOG_Tent(ii+1)=k*AOG(ii);
        else
            AOG_Tent(ii+1)=k*(1-AOG(ii));
        end
        %%
    end
    value(j)=sampen(AOG,1,0.2);
    value_LiLog(j)=sampen(AOG_Li_Log,1,0.2);
    % 加一行z
end

plot(k0,value_LiLog,'y');   % value_LiLog表示x
xlabel('\mu');ylabel('Sample Entropy');
hold on;
axis([0,50,0,3]);
plot(k0,value,'g');     % % value_LiLog表示y
%plot(k0,value_Log,'r');
legend('Y','X');
%box off;
box on;