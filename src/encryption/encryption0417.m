function [En_PtCloud] = encryption(PtCloud1)
% 点云校正
PtCloud_int = floor(PtCloud1.Location);      %点云整数部分，点之间也是有相关性的，如何量化相关性？
[m, n] = size(PtCloud_int);                 %统计大小
PtCloud_decimal = PtCloud1.Location - PtCloud_int;       %点云小数部分

%--------求点云的范围，将加密后的点云框选在此范围内，保持稳定性--------
[x_max, x_min] =ExtremeValue(PtCloud_int(:,1));
[y_max, y_min] =ExtremeValue(PtCloud_int(:,2));
[z_max, z_min] =ExtremeValue(PtCloud_int(:,3));
%--------将点云校正到0点，要考虑不需要校正的情况
%--------如果最小值不为0，校正，并标记为1
%{
tag = 0;
if x_min~=0
    PtCloud_int(:,1) = PtCloud_int(:,1) - x_min+1;
    tag = tag+1;
end
if y_min~=0
    PtCloud_int(:,2) = PtCloud_int(:,2) - y_min+1;
    tag=tag+2;
end
if z_min~=0
    PtCloud_int(:,3) = PtCloud_int(:,3) - z_min+1;
    tag = tag+4;
end
%}
PtCloud_int = AxisTranslation(PtCloud_int, x_min, y_min, z_min);
%% 加密
blockSize = 2;

% 密钥生成
a=1.8391; b=2.1325; c=1.3172;
x0 = 0.1; y0=0.2; z0=0.21;
KEY = keygen(PtCloud1.Location);
% output = MapSineHenon_fun( KEY(1), KEY(2), KEY(3),KEY(4), KEY(5), KEY(6), m*n+100);
output = MapSineHenon_fun(a, b, c, KEY(1), KEY(2), KEY(3), m*n+100);
x = output(1,:);
y = output(2,:);
z = output(3,:);

% 置乱
[En_PtCloud_int, En_PtCloud_decimal] = blockScrambling(PtCloud_int, PtCloud_decimal, blockSize, x, z);
% 整数部分扩散
[r, R, En_PtCloud_int,A] = TruthTableEncry0412(En_PtCloud_int, x, y);

En_PtCloud_int = deAxisTranslation(En_PtCloud_int, x_min, y_min, z_min);

En_PtCloud = En_PtCloud_decimal + En_PtCloud_int;
pc = pointCloud(En_PtCloud);
figure,pcshow(pc)
title('加密后的点云')

save key.mat x_min y_min z_min A
save('pc.eps', 'pc')
end
