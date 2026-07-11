close all,clear
output = MapSineHenon_fun(0.3, 0.3, 1.8, 0.1, 0.12, 0.1, 100);
plot(output(1,:),'r'),hold on
plot(output(2,:),'g'),hold on
plot(output(3,:),'b'),hold on

output1 = MapSineHenon_fun(0.3, 0.3+10^-15, 1.8, 0.1, 0.12, 0.1, 100);
plot(output1(1,:),'r--'),hold on
plot(output1(2,:),'g--'),hold on
plot(output1(3,:),'b--'),hold on
xlim([0 100])