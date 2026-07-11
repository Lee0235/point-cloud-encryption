clear
close all
vectorSize = 100;
x = zeros(1,vectorSize);
y = zeros(1,vectorSize);
z = zeros(1,vectorSize);
x(1) = 1.21;
y(1) = 0.1;
z(1) = 0.1;

a = 1.8;
b = 0.8;  %参数范围0-1.4
c = 4.3; %参数
%% a的分岔图
% {
figure
for a = 1:0.05:5
    for i=2:vectorSize+500
    x(i+1) = a*sin(pi*y(i)) + z(i);
%     y(i+1) = 1 - atan(b)*x(i) + z(i);
       y(i+1) = 1 - b*x(i)+ z(i);
    z(i+1) = mod(y(i)+c*x(i), 1);        
    end
    x = x(501:end);
    plot(a,x,'r.','MarkerSize',0.5)
    hold on
end
xlabel('a');    ylabel('x')

figure
for a = 0:0.05:5
    for i=2:vectorSize+500
    x(i+1) = a*sin(pi*y(i)) + z(i);
%     y(i+1) = 1 - atan(b)*x(i) + z(i);
       y(i+1) = 1 - b*x(i)+ z(i);
    z(i+1) = mod(y(i)+c*x(i), 1);        
    end
    y = y(501:end);
    plot(a,y,'r.','MarkerSize',0.5)
    hold on
end
xlabel('a');    ylabel('y')

figure
for a  = 0:0.05:5
    for i=2:vectorSize+500
    x(i+1) = a*sin(pi*y(i)) + z(i);
%     y(i+1) = 1 - atan(b)*x(i)+ z(i);
   y(i+1) = 1 - b*x(i)+ z(i);
    z(i+1) = mod(y(i)+c*x(i), 1);        
    end
    z = z(501:end);
    plot(a,z,'g.','MarkerSize',0.5)
    hold on
end
xlabel('a');    ylabel('z')
%----------------------------
%}

%% b的分岔图
%{
a = 1.2;
figure
for b = 0:0.05:10
    for i=2:vectorSize+500
    x(i+1) = a*sin(pi*y(i)) + z(i);
    y(i+1) = 1 - b/(b+1)*x(i) + z(i);
    z(i+1) = mod(y(i)+c*x(i), 1);        
    end
    x = x(501:end);
    plot(b,x,'r.','MarkerSize',0.5)
    hold on
end
xlabel('b');    ylabel('x')

figure
for b = 0:0.05:10
    for i=2:vectorSize+500
    x(i+1) = a*sin(pi*y(i)) + z(i);
    y(i+1) = 1 - b/(b+1)*x(i) + z(i);
    z(i+1) = mod(y(i)+c*x(i), 1);        
    end
    y = y(501:end);
    plot(b,y,'b.','MarkerSize',0.5)
    hold on
end
xlabel('b');    ylabel('y')

figure
for b = 0:0.05:10
    for i=2:vectorSize+500
    x(i+1) = a*sin(pi*y(i)) + z(i);
    y(i+1) = 1 - b/(b+1)*x(i) + z(i);
    z(i+1) = mod(y(i)+c*x(i), 1);        
    end
    z = z(501:end);
    plot(b,z,'g.','MarkerSize',0.5)
    hold on
end
xlabel('b');    ylabel('z')
%}

%% c的分岔图
%{
figure
for c = 0:0.05:10
    for i=2:vectorSize+500
%     x(i+1) = a*sin(pi*y(i)) + z(i);
    x(i+1) = mod(a*sin(pi*y(i)) + z(i),1);
    y(i+1) = 1 - b*x(i) + z(i);
    z(i+1) = mod(y(i)+c*x(i), 1);        
    end
    x = x(501:end);
    plot(c,x,'r.','MarkerSize',0.5)
    hold on
end
xlabel('c');    ylabel('x')

figure
for c = 0:0.05:10
    for i=2:vectorSize+500
%     x(i+1) = a*sin(pi*y(i)) + z(i);
    x(i+1) = mod(a*sin(pi*y(i)) + z(i),1);
    y(i+1) = 1 - b*x(i) + z(i);
%     y(i+1) = mod(1 - b*x(i) + z(i), 1);
    z(i+1) = mod(y(i)+c*x(i), 1);        
    end
    y = y(501:end);
    plot(c,y,'r.','MarkerSize',0.5)
    hold on
end
xlabel('c');    ylabel('y')

figure
for c = 0:0.05:10
    for i=2:vectorSize+500
%     x(i+1) = a*sin(pi*y(i)) + z(i);
    x(i+1) = mod(a*sin(pi*y(i)) + z(i),1);
    y(i+1) = 1 - b*x(i)+ z(i);
%     y(i+1) = mod(1 - b*x(i) + z(i), 1);
    z(i+1) = mod(y(i)+c*x(i), 1);        
    end
    z = z(501:end);
    plot(c,z,'g.','MarkerSize',0.5)
    hold on
end
xlabel('c');    ylabel('z')
%}