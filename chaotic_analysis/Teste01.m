%% 0-1test for Sine-Henon
% 调用z1test函数
% {
clc,clear all,close all;
tic
k0=0:0.02:4;    % 控制参数的范围
N=100;  % 每个参数迭代次数
MSvalue_Log1 = zeros(1,length(k0));
MSvalue_Log2 = zeros(1,length(k0));
MSvalue_Log3 = zeros(1,length(k0));
for j=1:length(k0)
    k=k0(j);
    AoG(1)=0.1;%初始值
    output = MapSineHenon_fun(0.3, k, 1.8, 0.1, 0.12, 0.1, N);      % 待测试的混沌系统
    x = output(1,:);
    y = output(2,:);
    z = output(3,:);
    MSvalue_Log1(j)=z1test(x);
    MSvalue_Log2(j)=z1test(y);
    MSvalue_Log3(j)=z1test(y);
end
t = toc

% 画图
plot(k0,MSvalue_Log1,'r','LineWidth',1);
hold on
plot(k0,MSvalue_Log2,'g','LineWidth',1);
hold on
plot(k0,MSvalue_Log3,'b','LineWidth',1);

% legend('SineHenon-X','SineHenon-Y','SineHenon-Z');
%}
%% 0-1test for Henon
% {
% clc,clear all,close all;

k0=0:0.02:4;    % 控制参数的范围
N=100;  % 每个参数迭代次数
He_value_Log1 = zeros(1,length(k0));
He_value_Log2 = zeros(1,length(k0));

for j=1:length(k0)
    k=k0(j);
    output = MapHenon_fun(k, 0.3, 0.1, 0.1, N);  % 待测试的混沌系统
    x = output(1,:);
    y = output(2,:);
    He_value_Log1(j)=z1test(x);
    He_value_Log2(j)=z1test(y);
end

plot(k0,He_value_Log1,'g--','LineWidth',1);
hold on
plot(k0,He_value_Log2,'b--','LineWidth',1);
hold on
% legend('Henon-X','Henon-Y');
%}

%% 0-1 test for Sine
% {
% clc,clear all,close all;

k0=0:0.02:4;    % 控制参数的范围
N=1000;  % 每个参数迭代次数
Sine_value_Log1 = zeros(1,length(k0));

for j=1:length(k0)
    k=k0(j);
    x = MapSine_fun(k, 0.1, N);  % 待测试的混沌系统
    Sine_value_Log1(j)=z1test(x);
end

plot(k0,Sine_value_Log1,'r--','LineWidth',1);
% legend('Ours-X','Ours-Y','Ours-Z','Henon-X','Henon-Y','Sine-X');
legend({'Ours-X','Ours-Y','Ours-Z','Henon-X','Henon-Y','Sine-X'},'Location','best','NumColumns',2)
axis([min(k0),max(k0), 0,1.2])
xlabel('\mu');ylabel('K');
ylim([-0.1,1.3])
%}
set(gca,'LineWidth',1.5)
% set(gca,'LineWidth',1)

%% 保存数据
test01_table = [k0', MSvalue_Log1', MSvalue_Log2', MSvalue_Log3', ...
    He_value_Log1', He_value_Log2',...
    Sine_value_Log1'];
save ('test01_table.mat','test01_table')
%% 原始0-1测试代码
%{
clc,clear all;
% k0=0:0.01:1;
k0=2.5:0.01:5.5;%u的范围
N=200;%每个参数迭代次数
for j=1:length(k0)
k=k0(j);
AoG(1)=0.1;%初始值
y(1)=0.3;
for ii=1:N
% AoG(ii+1)=4*k*AoG(ii)*(1-AoG(ii));
% AoG(ii+1)=(1-k/4)*sin(pi*0.3/AoG(ii)*(1-k*AoG(ii)/2));
AoG(ii+1)=(1-k/4)*sin(pi*y(ii)/AoG(ii)*(1-k*AoG(ii)/2));
y(ii+1)=(1-k/4)*sin(pi*AoG(ii)/y(ii)*(1-k*AoG(ii)/2));
end
value_Log(j)=z1test(y);
end
plot(k0,value_Log,'b');
xlabel('μ');ylabel('K');
%}

%%
%{
clear all
t = zeros(1,10);
for i = 1:10
   tic
k0=0:0.1:10;    % 控制参数的范围
N=100;  % 每个参数迭代次数
value_Log1 = zeros(1,N);
value_Log2 = zeros(1,N);
value_Log3 = zeros(1,N);
for j=1:length(k0)
    k=k0(j);
    AoG(1)=0.1;%初始值
    y(1)=0.3;
    output = SineHenonMap(0.3, k, 0.3, 0.1, 0.12, 0.1, N);
    x = output(1,:);
    y = output(2,:);
    z = output(3,:);
    value_Log1(j)=z1test(x);
    value_Log2(j)=z1test(y);
%     value_Log3(j)=z1test(y);
end
t(i) = toc;
end
disp('预分配内存,运行10次所用平均时间：')
disp(mean(t))
%}