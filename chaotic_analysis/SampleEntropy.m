%% SineHenon样本熵
clear all; 
close all
k0=0:0.02:4;  % u的范围
N=100;  % 每个参数迭代次数

a = 1.3;
b = 1.4;
c = 1.3;

for j=1:length(k0)
    k=k0(j);
    x(1) = 0.3503;
    y(1) = 0.6564;
    z(1) = 0.1;

    for i=1:N 
        x(i+1) = k*sin(pi*y(i)) + z(i);
%         x(i+1) = mod(k*sin(pi*y(i)) + z(i),1);
        y(i+1) = 1 - b*x(i)^2 + z(i);
        z(i+1) = mod(y(i)+c*x(i), 1);       
    end
    SHvalue_x(j)=sampen(x,1,0.2);
    SHvalue_y(j)=sampen(y,1,0.2);
    SHvalue_z(j)=sampen(z,1,0.2);
end

figure
plot(k0,SHvalue_x,'g');
hold on
plot(k0,SHvalue_y,'b');
xlabel('a');ylabel('Sample Entropy');
hold on;
% axis([0,50,0,3]);
plot(k0,SHvalue_z,'r');
hold on

%% sine样本熵
% k0=0:0.002:4;  % u的范围
for j=1:length(k0)
    k=k0(j);
    x(1) = 0.3503;

    for i=1:N 
        x(i+1) = k*x(i)*(1-x(i));       
    end
    Sinevalue_x(j)=sampen(x,1,0.2);
end

plot(k0,Sinevalue_x,'r--');
hold on

%% Henon
% k0=0:0.002:4;  % u的范围
b = 1.4;
for j=1:length(k0)
    k=k0(j);
    x(1) = 0.3503;
    for i=1:N 
        x(i+1) = k*x(i)*(1-x(i));  
        y(i+1) = b*x(i);
    end
    Henonvalue_x(j)=sampen(x,1,0.2);
    Henonvalue_y(j)=sampen(y,1,0.2);
end
plot(k0,Henonvalue_x,'g--');
hold on
plot(k0,Henonvalue_y,'b--');
legend('SineHenon-X','SineHenon-Y','SineHenon-Z','Sine','Henon-X','Henon-Y');

SampleEntropy_table = [k0; SHvalue_x; SHvalue_y; SHvalue_z; Henonvalue_x; Henonvalue_y; Sinevalue_x]';
save('SampleEntropy_table.mat', 'SampleEntropy_table')